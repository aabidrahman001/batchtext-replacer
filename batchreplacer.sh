if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <replacement_file> <input_file>"
  exit 1
fi

replacement_file="$1"
input_file="$2"

if [ ! -r "$replacement_file" ]; then
  echo "Error: Cannot read from replacement file: $replacement_file"
  exit 1
fi

if [ ! -r "$input_file" ]; then
  echo "Error: Cannot read from input file: $input_file"
  exit 1
fi

tmp_sed_script=$(mktemp)

echo "Please wait while performing keyword replacements..."

while IFS=$'\t' read -r keyword replacement
do
  keyword_escaped=$(sed 's/[\/&]/\\&/g' <<< "$keyword")
  replacement_escaped=$(sed 's/[\/&]/\\&/g' <<< "$replacement")
  
  echo "Replacing '$keyword' with '$replacement'..."
  
  echo "s/$keyword_escaped/$replacement_escaped/g" >> "$tmp_sed_script"
done < "$replacement_file"

sed -f "$tmp_sed_script" "$input_file" > output.txt

rm "$tmp_sed_script"

echo "Keyword replacements completed. Output saved in 'output.txt'."

