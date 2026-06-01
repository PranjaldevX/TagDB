# TagDB: The One-Loop Bash Database

TagDB is a lightning-fast, terminal-based database designed for tracking coding problems, solutions, and resources. It was built under intense constraints, relying purely on Linux stream processing.

## Constraints Mastered
* **One-Loop Warrior**: The entire script contains exactly ONE loop (the interactive REPL). All data processing is delegated to stream filters (`awk`, `grep`).
* **Compact Coder**: The script is ~60 lines, well under the 150-line limit.
* **Mini Databases**: A fully functional record/inventory store with add, list, tag-filtering, and global search capabilities.
* **Bash**: Leverages pipes, redirects, and text processing under pressure.

## Approach & Language-Specific Challenges
Building a database in Bash requires a complete paradigm shift. In Python or JavaScript, you would load data into an array of objects and loop through them. In Bash, doing that is painfully slow and complex. 

The main challenge was avoiding loops for data retrieval. To solve this, I designed a flat-file schema separated by pipes (`|`). Instead of writing Bash logic to find records, I piped the file directly into `grep` (for searching) and `awk` (for tag filtering). The language constraint forced a more elegant, UNIX-philosophy design where small, specialized tools are chained together to achieve complex results.

## Honest Self-Assessment
Where does the unfamiliarity show? 
While I successfully utilized stream processing, handling user input safely in Bash is notoriously tricky. The `add` command currently assumes the user won't type the delimiter (`|`) in their input, which would break the schema. A more robust (but longer) script would sanitize inputs. Additionally, I relied on `column -t` for table formatting, which is elegant but might not be installed on extremely bare-bones environments (like minimal Alpine docker images), showing a slight reliance on external binaries over pure Bash built-ins.

## Bonus Challenge (+5): Cross-Constraint Combo
**Collision:** "One-Loop Warrior" vs "Mini Databases"
Building a database inherently requires searching and aggregating records. My initial instinct was to write a loop to iterate over the database file line-by-line to find matches or calculate stats. However, this instantly violated the "One-Loop" constraint (since my interactive REPL prompt was already using my one allowed loop).

**Resolution:** I resolved this tension by fully embracing the "Bash" language constraint. I realized that tools like `awk` and `grep` iterate internally in highly optimized C binaries. By piping the database file into these tools (`grep -i "$keyword" "$DB_FILE"`), I achieved complex database queries in exactly 0 Bash loops. The tension between the constraints forced me to stop writing procedural "scripts" and start writing "data pipelines".
