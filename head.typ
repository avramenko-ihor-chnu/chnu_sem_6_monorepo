#import "../../../template.typ"

#show: template.template.with(
  course: sys.inputs.at("course"),
  author: sys.inputs.at("author"),
  addressee: sys.inputs.at("addressee"),
  date: sys.inputs.at("date"),
  task: sys.inputs.at("task"),
  topic: sys.inputs.at("topic"),
  group: sys.inputs.at("group"),
  title: sys.inputs.at("title"),
)
