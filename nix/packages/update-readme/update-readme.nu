def main [
  --readme: string
  --source: string
  --check
] {
  let rendered = (open --raw $source)
  let original = if ($readme | path exists) { open --raw $readme } else { "" }

  if $original == $rendered {
    print "README is already up to date."
    return
  }

  if $check {
    print $"README is out of date: ($readme)"
    exit 1
  }

  $rendered | save --force $readme
  print "README updated."
}
