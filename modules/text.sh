#!/bin/bash

# Text/Numbers processing module
MODULE_NAME="text"
MODULE_VERSION="1.2"
MODULE_DESCRIPTION="Text processing and RegEx functions"


# HOW TO USE THESE FUNCTIONS? With piping, of course!

function regex_email() {
# Extracts email addresses from input text.
# Example: cat source.html | regex_email
grep -E -o '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'
}


function regex_links_https() {
# Extracts all https links addresses from input text.
# Example: cat source.html | regex_links_https
grep -E -o "https?://[^][(){}<>[:space:]\"']+" | sed -E 's/[.,;:!?]+$//'
}


function regex_htmltag() {
# Matches HTML tags in input text, such as <div class="container"> and <img src="image.png" />
# Example: cat index.html | regex_htmltag
grep -E -o '<[a-zA-Z][a-zA-Z0-9]*[^>]*>'
}


function regex_ipaddress() {
# Extracts IP addresses from input text.
# Example: some_text | regex_ipaddress
grep -E -o '(^|[^0-9])([0-9]{1,3}\.){3}[0-9]{1,3}([^0-9]|$)' |
awk '{
  line=$0
  gsub(/^[^0-9]|[^0-9]$/, "", line)
  n=split(line, octet, ".")
  valid=(n == 4)
  for (i=1; i<=n; i++) if (octet[i] < 0 || octet[i] > 255) valid=0
  if (valid) print line
}'
}


function regex_price() {
# Extracts price values from input text.
# Example: echo "Cost: $456.68" | regex_price      ; outputs 456.68
sed 's/[^0-9.]//g'
}


function regex_number() {
# Extracts numeric values from input text.
# Example: echo "Cost: $ 456.68" | regex_number    ; outputs 456 and 68 on separate lines
# NB! Best to NOT use echo $456, because the first number after $ gets lost when using echo.
grep -E -o '[0-9]+'
}


function regex_phonenumber() {
# Extracts phone numbers from input text.
grep -E -o '(\+?[0-9]{1,3}[-. ]?)?(\(?[0-9]{2,4}\)?[-. ]?)?[0-9]{3,4}[-. ][0-9]{3,4}'
}


function regex_date() {
# Extracts various date formats like DD-MM-YYYY, YYYY/MM/DD, DD.MM.YYYY, etc.
# Example: echo "Date: 14.05.2022" | regex_date → 14.05.2022
grep -E -o '[0-9]{4}[./-][0-9]{2}[./-][0-9]{2}|[0-9]{2}[./-][0-9]{2}[./-][0-9]{4}'
}


function regex_time() {
# Extracts time from input text.
# Example: echo "2025-05-26T18:04:59+00:00" | regex_time → 18:04:59
grep -E -o '([01][0-9]|2[0-3]):[0-5][0-9](:[0-5][0-9])?'
}


function regex_usernamehandle() {
# Extracts usernames or handles, which start with @ from input text.
# Example: echo "This is @my_user useraccount" | regex_usernamehandle
grep -E -o '@[a-zA-Z0-9_]+'
}


function regex_hashtag() {
# Extracts hashtags from input text.
# Example: echo "This is #cool stuff" | regex_hashtag
grep -E -o '#[a-zA-Z0-9_]+'
}


function regex_youtube_id() {
# Extracts YouTube video ID from YouTube links.
# Example: echo "https://www.youtube.com/watch?v=dQw4w9WgXcQ" | regex_youtube_id    ; → dQw4w9WgXcQ
# Example: echo "https://youtu.be/abcd1234567" | regex_youtube_id    ; → abcd1234567
sed -nE 's~.*(v=|vi=|be/|embed/|shorts/|/v/|/e/|watch\?v=)([a-zA-Z0-9_-]{11}).*~\2~p'
}


function regex_sha256() {
# Extracts SHA-256 hashes from input text.
# Example: some_text | regex_sha256
grep -E -o '\b[a-fA-F0-9]{64}\b'
}


function regex_bitcoin() {
# Extracts Bitcoin addresses from input text.
# Example: some_text | regex_bitcoin
grep -E -o '\b[13][a-km-zA-HJ-NP-Z1-9]{25,34}\b'
}


function regex_uuid() {
# Extracts UUIDs from input text.
# Example: some_text | regex_uuid
grep -E -o '\b[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\b'
}


function regex_sql() {
# Extracts SQL commands from input text.
# Example: some_text | regex_sql
grep -E -o '\b(SELECT|INSERT|UPDATE|DELETE)\b[^;]+;'
}


function sed_comma2dot() {
# Replaces commas with dots in input text.
# Example: echo "1,23" | sed_comma2dot
sed 's/,/./g'
}


function sed_dot2comma() {
# Replaces dots with commas in input text.
# Example: echo "1.23" | sed_dot2comma    ; result: 1,23
sed 's/\./,/g'
}


function sed_space_removeextra() {
# Replaces multiple (white)spaces with one space.
# Example: echo "This    is some text" | sed_space_removeextra
sed 's/[[:space:]]\+/ /g'
}


function sed_space_trim() {
# Removes leading and trailing whitespaces.
sed 's/^[[:space:]]*//;s/[[:space:]]*$//'
}


function sed_space_removeall() {
# Removes all whitespaces (Spaces, Tabs, Newlines)
sed ':a;N;$!ba;s/[[:space:]]//g'
}


function sed_keep_textandnumbers() {
# Filters out text characters and numbers from the input text.
sed 's/[^[:alnum:]]//g'
}


function sed_keep_numbers() {
# Keeps only numbers in output.
sed 's/[^0-9]//g'
}


function sed_keep_price() {
# Extracts price values from input text.
# Example: echo "Cost: $456.68" | sed_keep_price      ; outputs 456.68
# Alias function: regex_price
sed 's/[^0-9.]//g'
}


function sed_upper2lowercase() {
# Changes input text to all lower case letters.
# Example: echo "This is OuTStanding" | sed_upper2lowercase
sed 's/[A-Z]/\L&/g'
}


function sed_add2end() {
# Adds a suffix to each line.
# Example: echo -e "Line1\nLine2" | sed_add2end
# Output:
# Line1 [SUFFIX]
# Line2 [SUFFIX]
local suffix="${1:-}"
[[ $# -eq 1 ]] || { echo "Usage: sed_add2end <suffix>" >&2; return 2; }
awk -v suffix="$suffix" '{ print $0 suffix }'
}


function sed_removelastline() {
# Removes the last line in the input text.
sed '$d'
}


function sed_removefirstline() {
# Removes the first line in the input text.
sed '1d'
}


function sed_keeplastword() {
# Keeps only the last word (after whitespace).
# Example: echo "This is some text here" | sed_keeplastword    ; output is: here
sed -E 's/.*[[:space:]]//g'
}


function sed_addemptyline() {
# Adds a new blank line to the text input.
sed 'G' 
}


function sed_removeemptylines() {
# Removes all blank/empty lines in the text input.
sed '/^[[:space:]]*$/d'
}


function sed_joinlines() {
# Removes "\n" "\r" from the end to join two lines into one, plus removes whitespaces from the end.
sed 's/\r//' | tr -d '\n' | sed 's/[ \t]*$//'
}


function sed_joinlines_commasep() {
# Removes \r, join lines with ", ", and removes trailing whitespaces.
awk '{ sub(/\r$/, ""); lines[++n]=$0 } END { for (i=1;i<=n;i++) printf "%s%s", (i>1 ? ", " : ""), lines[i]; if (n) print "" }'
}


function sed_joinlines_semicolonsep() {
# Removes \r, joins lines with "; ", and removes the trailing separator.
awk '{ sub(/\r$/, ""); lines[++n]=$0 } END { for (i=1;i<=n;i++) printf "%s%s", (i>1 ? "; " : ""), lines[i]; if (n) print "" }'
}


function sed_cleantext() {
# Removes the weird metadata characters from the input text.
sed 's/\x1b\[[0-9;]*m//g'
}


function sed_keeplinesbetween() {
# Outputs only the lines between certain keywords, taking in as parameters the starting line keyword and the ending line keyword.
# Example: Let's say you have a file.txt with these lines:
# Hey brother,
# Did you know
# that this is some text
# and SED is a cool piece of software?
# ----
# cat file.txt | sed_keeplinesbetween Did ----
if [ "$#" -ne 2 ]; then echo "Usage: sed_keeplinesbetween <start_word> <end_word>"; return 1; fi
local start_word="$1" end_word="$2"
awk -v start="$start_word" -v end="$end_word" '
  !printing && index($0, start) { printing=1 }
  printing { print }
  printing && index($0, end) == 1 { exit }
'
}


function sed_keeplines_after() {
# Keeps only lines with something after a certain character, for example ⟩ followed by a space.
if [ "$#" -ne 1 ]; then
echo "Keeps only lines with something after a certain character, for example ⟩ followed by a space."
echo "Usage example: sed_keeplines_after '⟩ '"
return 1
fi
local marker="$1"
awk -v marker="$marker" '
  {
    pos=index($0, marker)
    if (pos && substr($0, pos + length(marker)) ~ /[^[:space:]]/) print
  }
'
}


function sed_keepline() {
# Keeps only the certain row/line from the input text.
if [ "$#" -ne 1 ]; then echo "Usage example: sed_keepline 2"; return 1; fi
local rownumber="$1"
[[ "$rownumber" =~ ^[1-9][0-9]*$ ]] || { echo "Line number must be a positive integer." >&2; return 2; }
sed -n "${rownumber}p"
}

function sed_keeplinesrange() {
# Keep a range of lines
if [ "$#" -ne 2 ]; then echo "Usage: sed_keeplinesrange <start_line_number> <end_line_number>"; return 1; fi
local start="$1"
local end="$2"
[[ "$start" =~ ^[1-9][0-9]*$ && "$end" =~ ^[1-9][0-9]*$ && start -le end ]] || { echo "Invalid line range." >&2; return 2; }
sed -n "${start},${end}p"
}

# Delete a specific line
function sed_removeline() {
if [ "$#" -ne 1 ]; then echo "Usage: sed_removeline <line_number_number>"; return 1; fi
local row="$1"
[[ "$row" =~ ^[1-9][0-9]*$ ]] || { echo "Line number must be a positive integer." >&2; return 2; }
sed "${row}d"
}


function sed_removelinesrange() {
# Delete a range of lines
if [ "$#" -ne 2 ]; then echo "Usage: sed_removelinesrange <start_line_number> <end_line_number>"; return 1; fi
local start="$1"
local end="$2"
[[ "$start" =~ ^[1-9][0-9]*$ && "$end" =~ ^[1-9][0-9]*$ && start -le end ]] || { echo "Invalid line range." >&2; return 2; }
sed "${start},${end}d"
}


function row() {
# Multifunctional function to keep or delete/remove lines (rows) of the input text
if [ "$#" -lt 2 ]; then echo "Usage: row <keep|delete> <line_number|start,end|first|last>"; echo "Example: inputtext | row keep 2"; echo "Example: inputtext | row delete first"; return 1; fi
local mode="$1"
local spec="$2"
case "$spec" in
        first) spec="1"
        ;;
        last) spec="\$"
        ;;
esac
if [[ "$spec" != '\$' && ! "$spec" =~ ^[1-9][0-9]*(,[1-9][0-9]*)?$ ]]; then
    echo "Invalid row specification: $2" >&2
    return 2
fi
case "$mode" in
    keep)
        sed -n "${spec}p"
        ;;
    delete)
        sed "${spec}d"
        ;;
    remove) # remove would do the same as delete
        sed "${spec}d"
        ;;
    *)
        echo "Error: mode must be 'keep' or 'delete' or 'remove'"
        return 1
        ;;
esac
}



function regex_keep_number() {
# Keeps only the numbers and dots (.) which are found from the input text.
# Example: echo "The price is 0.54 USD" | regex_keep_number    ; Output: 0.54
grep -oE "[0-9]+\.[0-9]+"
}


function regex_keep_numberof_decimals() {
# Keeps only a selected number of decimals after dot (.)
# Ex: echo "0.24005" | regex_keep_numberof_decimals 2
# Output: 0.24
local digits="${1:-2}"
[[ "$digits" =~ ^[1-9][0-9]*$ ]] || { echo "Decimal count must be a positive integer." >&2; return 2; }
grep -oE "[0-9]+\.[0-9]{1,$digits}"
}


function regex_until() {
# Deletes everything after a certain character.
# Example: echo "helloXworld" | regex_until "X"    ->    Output: hello
local marker="${1:-}"
[[ -n "$marker" ]] || { echo "Usage: regex_until <literal-text>" >&2; return 2; }
awk -v marker="$marker" '{ pos=index($0, marker); print pos ? substr($0, 1, pos-1) : $0 }'
}


function regex_until_specialchar() {
# If input text contains special characters like / or &, then uses a different delimiter (| instead of /):
# Example: echo "some text & with" | regex_until_specialchar '&'    ; Output: some text
local char="$1"
[[ -n "$char" ]] || { echo "Usage: regex_until_specialchar <literal-text>" >&2; return 2; }
awk -v marker="$char" '{ pos=index($0, marker); print pos ? substr($0, 1, pos-1) : $0 }'
}


function regex_awk_seen() {
# Skips the already seen outputs/text when going through the lines of text.
# The point is to not show duplicate lines, if these have already displayed once.
awk '!seen[$0]++'
}


function regex_awk_sum() {
# Adds numbers, that are outputted on lines of text, by summing them together.
# Very useful for calculating sums.
# Example: cat numbers.txt | regex_awk_sum
# If numbers.txt file contains "4.52" on the first line, and "2" on second line,
# then the output is the sum of them (4.52 + 2), in this case 6.52
awk '{sum+=$1} END {print sum}'
}


function regex_awk_remove_betweenwords() {
# Removes a part of the input text, that is between two defined words.
# Example: echo "This is some random text" | regex_awk_remove_betweenwords "This" "some"
# outputs to " random text"
[[ $# -eq 2 && -n "$1" && -n "$2" ]] || { echo "Usage: regex_awk_remove_betweenwords <start> <end>" >&2; return 2; }
local start="$1" end="$2"
awk -v s="$start" -v e="$end" '
  {
    a=index($0, s)
    if (!a) { print; next }
    rest=substr($0, a + length(s))
    b=index(rest, e)
    if (!b) { print; next }
    print substr($0, 1, a-1) substr(rest, b + length(e))
  }
'
}


function regex_awk_keep_betweenwords() {
# Keeps a part of the input text, starting with the first word and ending with the second.
# Example: echo "This is some random text" | regex_awk_keep_betweenwords "some" "text"
# outputs to: "some random text", so it keeps the beginning word and the ending word also.
[[ $# -eq 2 && -n "$1" && -n "$2" ]] || { echo "Usage: regex_awk_keep_betweenwords <start> <end>" >&2; return 2; }
local start="$1" end="$2"
awk -v s="$start" -v e="$end" '
  {
    a=index($0, s)
    if (!a) next
    rest=substr($0, a)
    b=index(rest, e)
    if (b) print substr(rest, 1, b + length(e) - 1)
  }
'
}


function regex_awk_removeprefixes() {
# Removes lines that are prefixes of longer lines
awk '
    {
      lines[NR]=$0
    }
    END {
      for(i=1;i<=NR;i++) {
        keep=1
        for(j=1;j<=NR;j++) {
          if(i!=j && index(lines[j], lines[i])==1 && length(lines[j])>length(lines[i])) {
            keep=0
            break
          }
        }
        if(keep) print lines[i]
      }
    }'
}


function sed_keep_between_xml() {
# Keeps only the part of data between XML format data like <something>data</something>
# Example: echo "<title>New video</title>" | sed_keep_betweenxmlwords "title"
# outputs to: "New video"
local tag="${1:-}"
[[ "$tag" =~ ^[A-Za-z_][A-Za-z0-9_.:-]*$ ]] || { echo "Usage: sed_keep_between_xml <tag-name>" >&2; return 2; }
awk -v opening="<$tag>" -v closing="</$tag>" '
  {
    a=index($0, opening)
    if (!a) next
    rest=substr($0, a + length(opening))
    b=index(rest, closing)
    if (b) print substr(rest, 1, b-1)
  }
'
}


function regex_jq() {
# Function to simplify jq filtering with SQL-like syntax and logical operators
# Usage: echo "$json" | regex_jq where <field>=<value>|<field>~<regex> [and|or <field>=<value>|<field>~<regex> ...] get <target_field>
# Supports multiple 'where' conditions combined with AND and OR logic.
# '=' for exact match, '~' for regex match.
if [ "$#" -lt 3 ]; then
echo "Function for extracting needed fields from JSON format."
echo "Usage: regex_jq where <field>=<value> get <target_field>"
echo "Usage: regex_jq where <field>=<value>|<field>~<regex> [and|or <field>=<value>|<field>~<regex> ...] get <target_field>"
echo ""
echo "Let's say you have this input: { "id": "79997538", "name": "Bachelor.In.Paradise.S10E05.720p.HEVC.x265-MeGusta", "info_hash": "B067D418BE580B3140091F6A4BBD3F4E61ECB0C1" }"
echo "and you want the name field which corresponds to the id field 79997538 or you want the respective info_hash field of some corresponding name field."
echo "cat some.json | regex_jq where id=79997538 get name"
echo "cat some.json | regex_jq where name=Bachelor.In.Paradise.S10E07.1080p.WEB.h264-EDITH get info_hash"
echo ""
echo "More examples:"
echo "cat some.json | regex_jq where name~S10E05 get id"
echo "cat some.json | regex_jq where status=vip and seeders=5 get name"
echo "cat some.json | regex_jq where name~S10E0[45] and username=TvTeam get id"
echo "cat some.json | regex_jq where name~"1080p.*HEVC.*MeGusta" get info_hash"
echo "cat some.json | regex_jq where username~jaja and status=vip or status=other get name"
echo ""
return 1
fi
command -v jq >/dev/null 2>&1 || { echo "regex_jq: jq is required" >&2; return 1; }
local jq_expr=""
local operator=""
local get_field=""
local condition cond_expr field value regex field_json value_json

while [ "$#" -gt 0 ]; do
case "$1" in
    where)
        shift
        ;;
    and|or)
        [[ -n "$jq_expr" && -z "$operator" ]] || { echo "Unexpected operator: $1" >&2; return 2; }
        operator="$1"
        shift
        ;;
    get)
        [[ $# -ge 2 ]] || { echo "Missing field after get" >&2; return 2; }
        get_field="$2"
        shift 2
        ;;
    *)
        condition="$1"
        shift
        cond_expr=""
        if [[ "$condition" == *"="* ]]; then
            field="${condition%%=*}"
            value="${condition#*=}"
            [[ "$field" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || { echo "Invalid field: $field" >&2; return 2; }
            field_json=$(jq -Rn --arg v "$field" '$v') || return 1
            value_json=$(jq -Rn --arg v "$value" '$v') || return 1
            cond_expr="(.[$field_json] == $value_json)"
        elif [[ "$condition" == *"~"* ]]; then
            field="${condition%%~*}"
            regex="${condition#*~}"
            [[ "$field" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || { echo "Invalid field: $field" >&2; return 2; }
            field_json=$(jq -Rn --arg v "$field" '$v') || return 1
            value_json=$(jq -Rn --arg v "$regex" '$v') || return 1
            cond_expr="((.[$field_json] | tostring) | test($value_json))"
        else
        echo "Invalid condition: $condition"
        return 1
        fi
        
        if [[ -n "$operator" ]]; then
            jq_expr="($jq_expr) $operator ($cond_expr)"
            operator=""
        else
            jq_expr="$cond_expr"
        fi
        ;;
esac
done
if [ -z "$get_field" ]; then echo "No target field specified with get"; return 1; fi
[[ -n "$jq_expr" && -z "$operator" ]] || { echo "Incomplete where expression" >&2; return 2; }
[[ "$get_field" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || { echo "Invalid target field: $get_field" >&2; return 2; }
field_json=$(jq -Rn --arg v "$get_field" '$v') || return 1
jq -r "(if type == \"array\" then .[] else . end) | select($jq_expr) | .[$field_json]"
}




# -- ADDITIONAL INFO ABOUT SORTING FUNCTIONS BELOW --

# Sorting down or up, based on the number and sorting based on column
# e.g. the input for sorting is looks like:
# Toivo,Teivas,34.03,Something
# Annika,Leivas,-54.00,Somethingelse
# then the column to be sorted by is 3, and separator is automatically set to ","

#| Function                          | Sort Order | Based On    | Result Starts With |
#| ---------------------------- | ------------ | ------------- | -------------------- |
#| `sortdown_colnum`         | Ascending  | Real values | Most negative      |
#| `sortup_colnum`             | Descending | Real values | Most positive      |
#| `sortdown_abs_colnum` | Ascending  | Abs values  | Closest to 0         |
#| `sortup_abs_colnum`   | Descending | Abs values  | Furthest from 0    |

function sortdown_colnum() {
# Sorts input data by a specified column in descending numerical order.
# Example: cat data.csv | sortdown_colnum 3    ; sorting based on the column number 3
local col="$1"
[[ "$col" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: sortdown_colnum <column-number>" >&2; return 2; }
awk -F',' -v col="$col" '{ print $col "|" $0 }' | sort -t'|' -k1,1n | cut -d'|' -f2-
}


function sortup_colnum() {
# Sorts input data by a specified column in ascending numerical order.
# Example: cat data.csv | sortup_colnum 3    ; sorting based on the column number 3
local col="$1"
[[ "$col" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: sortup_colnum <column-number>" >&2; return 2; }
awk -F',' -v col="$col" '{ print $col "|" $0 }' | sort -t'|' -k1,1nr | cut -d'|' -f2-
}


function sortdown_abs_colnum() {
# Sorts input data by a specified column in descending order, treating negative values as positive.
# Example: cat data.csv | sortdown_abs_colnum 3
local col="$1"
[[ "$col" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: sortdown_abs_colnum <column-number>" >&2; return 2; }
awk -F',' -v col="$col" '{
  a = $col
  gsub(/-/, "", a)
  print a "|" $0
}' | sort -t'|' -k1,1n | cut -d'|' -f2-
}


function sortup_abs_colnum() {
# Sorts input data by a specified column in ascending order, treating negative values as positive.
# Example: cat data.csv | sortup_abs_colnum 3
local col="$1"
[[ "$col" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: sortup_abs_colnum <column-number>" >&2; return 2; }
awk -F',' -v col="$col" '{
  a = $col
  gsub(/-/, "", a)
  print a "|" $0
}' | sort -t'|' -k1,1nr | cut -d'|' -f2-
}


function sort_col() {
# Sorts input data by a specified column number, either numerically or alphabetically, based on the mode (up or down).
# Example: cat data.csv | sort_col 2 up
# sort_col 2 up - sorts A-Z, if used non-numerical, but words
# sort_col 2 down - sorts Z-A
local col="$1"
local mode="$2"
[[ "$col" =~ ^[1-9][0-9]*$ ]] || { echo "Usage: sort_col <column-number> <up|down|upabs|downabs>" >&2; return 2; }

awk -F',' -v col="$col" '
BEGIN { is_number=1 }
{
  field = $col
  # Check if its a number (handle negatives & decimals)
  if (field !~ /^-?[0-9]+(\.[0-9]+)?$/) {
    is_number = 0
  }
  data[NR] = $0
  fields[NR] = field
}
END {
  for (i = 1; i <= NR; i++) {
    val = fields[i]
    if (is_number && (mode == "upabs" || mode == "downabs")) {
      gsub(/-/, "", val)
    }
    if (is_number)
      printf("%20.10f|%s\n", val, data[i])
    else
      print val "|" data[i]
  }
}
' mode="$mode" | {
  case "$mode" in
    up|upabs)
      sort
      ;;
    down|downabs)
      sort -r
      ;;
    *)
      echo "Invalid mode: $mode" >&2
      return 1
      ;;
  esac
} | cut -d'|' -f2-
}



function prefix_suffix_to_lines() {
# Function for adding some text or characters in front of and to the end of text/lines found in the input file.
# Usage: prefix_suffix_to_lines <input-file> <prefix> [suffix]" >&2
# Usage example: prefix_suffix_to_lines input.txt 'https://www.some.com/' '"'
# That adds https://www.some.com/ to the front of every line (prefix) and quotation mark after (suffix).
# Note that the suffix is optional.
if [ "$#" -lt 2 ]; then
echo "Function for adding some text or characters in front of and to the end of text/lines found in the input file."
echo "Usage: prefix_suffix_to_lines <input-file> <prefix> [suffix]" >&2
echo "Usage example: prefix_suffix_to_lines input.txt 'https://www.some.com/' '\"' "
echo "That adds https://www.some.com/ to the front of every line (prefix) and quotation mark after (suffix)."
echo "Note that the suffix is optional."
return 1
fi

local inputfile="$1"
local prefix="$2"
local suffix="$3"

[[ -r "$inputfile" ]] || { echo "Cannot read input file: $inputfile" >&2; return 1; }

while IFS= read -r line || [[ -n "$line" ]]; do  # Also process a final line without a newline
if [[ -z "$line" ]]; then
  printf '%s\n' ""
else
  printf '%s\n' "${prefix}${line}${suffix}"
fi
done < "$inputfile"
}


