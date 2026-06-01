#!/bin/bash

# TagDB - A Topic-Wise Database for Coding Problems
# Built for the One-Loop Warrior & Compact Coder challenge.

DB_FILE=".tagdb_data"

# Initialize database file if it doesn't exist
[ ! -f "$DB_FILE" ] && touch "$DB_FILE"

print_header() {
    echo -e "ID | Tags | Title | Problem URL | Solution | Video URL\n---|---|---|---|---|---"
}

echo "======================================"
echo " Welcome to TagDB! Type 'help'."
echo "======================================"

# THE ONE LOOP - REPL (Read-Eval-Print Loop)
while read -r -p "tagdb> " cmd arg1 arg2; do
    case "$cmd" in
        add)
            echo "--- New Problem ---"
            read -r -p "Title: " title
            read -r -p "Tags (e.g. #dp #arrays): " tags
            read -r -p "Problem URL: " prob_url
            read -r -p "Solution Link/Path: " sol_url
            read -r -p "Video URL: " vid_url
            
            # O(1) ID Generation
            id=$(( $(wc -l < "$DB_FILE") + 1 ))
            
            # O(1) Append to Log (The Database)
            echo "$id | $tags | $title | $prob_url | $sol_url | $vid_url" >> "$DB_FILE"
            echo "Success: Added record #$id"
            ;;
            
        list)
            if [ ! -s "$DB_FILE" ]; then 
                echo "Database is empty. Use 'add' to create a record."
            else
                (print_header; cat "$DB_FILE") | column -t -s '|'
            fi
            ;;
            
        topic|tag)
            if [ -z "$arg1" ]; then 
                echo "Usage: topic <#tag>"
            else
                (print_header; grep -i "$arg1" "$DB_FILE") | column -t -s '|'
            fi
            ;;
            
        search)
            if [ -z "$arg1" ]; then 
                echo "Usage: search <keyword>"
            else
                (print_header; grep -i "$arg1" "$DB_FILE") | column -t -s '|'
            fi
            ;;
            
        stats)
            echo "--- Most Practiced Topics ---"
            # Stream Processing Pipeline: Extract tags -> split by space -> filter # -> count
            awk -F' \\| ' '{print $2}' "$DB_FILE" | tr ' ' '\n' | grep '^#' | sort | uniq -c | sort -nr
            ;;
            
        help)
            echo "Available Commands:"
            echo "  add              - Interactively add a new coding problem"
            echo "  list             - Show all problems"
            echo "  topic <#tag>     - Filter by a specific tag (e.g., topic #dp)"
            echo "  search <keyword> - Search all fields for a keyword"
            echo "  stats            - View topic frequency leaderboard"
            echo "  quit / exit      - Exit TagDB"
            ;;
            
        quit|exit)
            echo "Keep coding!"
            break
            ;;
            
        "") 
            # Ignore empty lines
            ;;
            
        *) 
            echo "Unknown command: $cmd. Type 'help' for options." 
            ;;
    esac
done
