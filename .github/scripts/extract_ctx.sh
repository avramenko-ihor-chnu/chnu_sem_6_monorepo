#!/usr/bin/env bash

TARGET_DIR="${1:-.}"

get_files() {
  git -C "$TARGET_DIR" ls-files | grep -E '\.(rs|js|py|kt|kts|ts|php)$'
}

declare -A langs=([rs]=rust [js]=js [py]=python [kt]=kotlin [kts]=kotlin [ts]=ts [php]=php)

get_files | while read -r FILE; do
    FULL_PATH="$TARGET_DIR/$FILE"

    EXT="${FILE##*.}"
    lang=${langs[$EXT]}

    awk -v lang="$lang" '
        /LLM-CTX-BEGIN:/ {
            in_block = 1;
            split($0, arr, "LLM-CTX-BEGIN: ");
            comment = arr[2];
            next;
        }
        /LLM-CTX-END/ {
            if (in_block) {
                printf "\n# %s\n```%s\n%s\n```\n", comment, lang, code;
                code = "";
                in_block = 0;
            }
            next;
        }
        in_block {
            code = (code == "" ? $0 : code ORS $0);
        }
    ' "$FULL_PATH"
done
