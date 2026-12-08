def main [title: string = "未命名文章"] {
  let now = date now
  let identifier = ($now | format date "%Y-%m-%d-%H%M%S")
  let post_dir = (["src" "content" "posts" $identifier] | path join)
  let target_path = ([$post_dir "index.md"] | path join)

  if ($target_path | path exists) {
    error make { msg: $"Blog post already exists: ($target_path)" }
  }

  let date = ($now | format date "%Y-%m-%dT%H:%M:%S%:z")
  let yaml_title = ($title | to json -r)
  mkdir $post_dir
  [
    '---'
    $'title: ($yaml_title)'
    $'date: "($date)"'
    'draft: true'
    '# description: ""'
    '# tags: ["Relationships", "Cognition", "Technology", "Product", "Business"]'
    '# ai: none # none | assisted | generated'
    '# toc: true'
    '---'
    ''
    ''
  ] | str join (char nl) | save $target_path

  ^code $target_path
}
