#!/bin/bash

line_edit() {
    local text="$1"
    echo "$text" | while read count result; do
        echo "$result - $count requests"
    done
}

echo "Top 5 IP addresses with the most requests:"
top_1=$( awk '{print $1}' ./nginx-access.log | sort | uniq -c | sort -k1 -nr | head -n 5)
line_edit "$top_1"
echo 


echo "Top 5 most requested paths:"
top_2=$(awk -F'"' '{print $2}' ./nginx-access.log  | awk '{print $2}' | sort | uniq -c | sort -k1 -nr | head -n 5)
line_edit "$top_2"
echo 

echo "Top 5 response status codes"
top_3=$(awk -F'"' '{print $3}' ./nginx-access.log  | awk '{print $1}' | sort | uniq -c | sort -k1 -nr | head -n 5)
line_edit "$top_3"
echo 

echo "Top 5 user agents"
top_4=$(awk -F'"' '{print $6}' ./nginx-access.log  | sort | uniq -c | sort -k1 -nr | head -n 5)
line_edit "$top_4"
echo 