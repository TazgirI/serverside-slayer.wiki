# This is a hurried chat GPT generation, I don't know bash but needed a custom Sidebar generation
#!/bin/bash

# Files to ignore
IGNORE_FILES=("GenerateSidebar.sh","_Sidebar.md",".gitignore")

rm -f _Sidebar.md
echo "# Wiki Sidebar" >> _Sidebar.md

declare -A file_order

# Find all .md and .txt files in current dir (ignore missing files gracefully)
shopt -s nullglob
files=( *.md *.txt )
shopt -u nullglob

# If no files found, exit early
if [ ${#files[@]} -eq 0 ]; then
  echo "No .md or .txt files found."
  exit 0
fi

for f in "${files[@]}"; do
  # Skip ignored files
  skip=false
  for ignore in "${IGNORE_FILES[@]}"; do
    if [[ "$f" == "$ignore" ]]; then
      skip=true
      break
    fi
  done
  $skip && continue

  ext="${f##*.}"
  order=9999

  # Check order tag inside .md and .txt files
  if [[ "$ext" == "md" || "$ext" == "txt" ]]; then
    order_line=$(grep -m1 '<!-- order: [0-9]\+ -->' "$f")
    if [[ $order_line =~ ([0-9]+) ]]; then
      order="${BASH_REMATCH[1]}"
    fi
  fi

  file_order["$f"]=$order
done

# Output files sorted by order
for file in "${!file_order[@]}"; do
  echo "${file_order[$file]} $file"
done | sort -n | while read -r order file; do
  ext="${file##*.}"
  name="${file%.*}"

  if [[ "$ext" == "txt" ]]; then
    # Output .txt file as header (##) without link
    echo "## $name" >> _Sidebar.md
    echo "" >> _Sidebar.md
  elif [[ "$ext" == "md" ]]; then
    # Output .md file as sidebar link
    echo "- [$name]($name)" >> _Sidebar.md

    # Process headers inside .md file
    grep '^##' "$file" | sed -E 's/^(#{2,}) (.*)/\1|\2/' | while IFS='|' read -r hashes header; do
      indent=$(( ${#hashes} - 1 ))
      display_text="$header"
      anchor=$(echo "$header" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9 ]//g' | tr ' ' '-')
      printf "%*s- [%s](%s#%s)\n" $((indent * 2)) '' "$display_text" "$name" "$anchor" >> _Sidebar.md
    done
    echo "" >> _Sidebar.md
  fi
done
