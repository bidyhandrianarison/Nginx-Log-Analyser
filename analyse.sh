#! /bin/sh

echo "Top 5 IP addresses with the most requests:"
awk '{print $1}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{printf "%s - %s requests\n", $2, $1}'

echo
echo "Top 5 most requested paths:"
awk '{print $7}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{printf "%s - %s requests\n", $2, $1}'

echo
echo "Top 5 response status codes:"
awk '{for (i=1; i<=NF; i++) if ($i ~ /^[1-5][0-9][0-9]$/) {print $i; break}}' nginx-access.log | sort | uniq -c | sort -nr | head -5 | awk '{printf "%s - %s requests\n", $2, $1}'

echo
echo "Top 5 user agents:"
sed -E 's/ .*"([^"]*)"$/\1/' nginx-access.log | sort | uniq -c | sort -nr | head -5 | sed -E 's/^ *([0-9]+) (.*)$/\2 - \1 requests/'
