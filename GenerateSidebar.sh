#!/bin/bash

rm -f _Sidebar.md
echo "# Wiki Sidebar" >> _Sidebar.md

for f in *.md; do
  [[ "$f" == _* ]] && continue
  name="${f%.md}"
  echo "- [$name]($name)" >> _Sidebar.md
  grep '^##' "$f" | sed -E 's/^(#{2,}) (.*)/\1|\2/' | while IFS='|' read hashes header; do
    indent=$(( ${#hashes} - 1 ))
    anchor=$(echo "$header" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9 ]//g' | tr ' ' '-')
    printf "%*s- [%s](%s#%s)\n" $((indent * 2)) '' "$header" "$name" "$anchor" >> _Sidebar.md
  done
  echo "" >> _Sidebar.md
done
