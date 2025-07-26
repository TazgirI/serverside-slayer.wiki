# This is a hurried chat GPT generation, I don't know bash but needed a custom Sidebbar generation
#!/bin/bash

# Files to ignore
IGNORE_FILES=("GenerateSidebar.sh")

rm -f _Sidebar.md

# Get and sort all .md and .txt files numerically by prefix number
mapfile -t files < <(ls *.{md,txt} 2>/dev/null | grep -vE '^_' | sort -t'-' -k1,1n)

for f in "${files[@]}"; do
  # Skip ignored files
  skip_file=false
  for ignore in "${IGNORE_FILES[@]}"; do
    if [[ "$f" == "$ignore" ]]; then
      skip_file=true
      break
    fi
  done
  $skip_file && continue

  ext="${f##*.}"                # get extension
  name="${f%.*}"                # strip extension
  display_name="${name#*-}"     # strip number prefix for display

  if [[ "$ext" == "txt" ]]; then
    # Output as header (##), no link
    echo "## $display_name" >> _Sidebar.md
    echo "" >> _Sidebar.md
  elif [[ "$ext" == "md" ]]; then
    # Output as sidebar link
    echo "- [$display_name]($name)" >> _Sidebar.md

    # Process headers inside .md file
    grep '^##' "$f" | sed -E 's/^(#{2,}) (.*)/\1|\2/' | while IFS='|' read hashes header; do
      indent=$(( ${#hashes} - 1 ))

      # Trim display text at " - ", but keep full header for anchor
      display_text="${header%% - *}"
      [[ -z "$display_text" ]] && display_text="$header"

      # Build anchor from full header
      anchor=$(echo "$header" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9 ]//g' | tr ' ' '-')

      printf "%*s- [%s](%s#%s)\n" $((indent * 2)) '' "$display_text" "$name" "$anchor" >> _Sidebar.md
    done
    echo "" >> _Sidebar.md
  fi
done
