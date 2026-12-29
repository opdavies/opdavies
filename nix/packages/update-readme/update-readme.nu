def main [
  --readme: string
  --source: string
] {
  let rendered = (open --raw $source)
  let original = if ($readme | path exists) { open --raw $readme } else { "" }

  if $original == $rendered {
    print "README is already up to date."
    return
  }

  $rendered | save --force $readme
  print "README updated."
}
