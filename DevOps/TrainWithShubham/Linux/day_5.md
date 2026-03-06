# Pro Linux Commands

awk
sed
grep

## awk
awk -  text-processing command in Linux used to analyze, filter, and manipulate structured data such as logs, CSV files, and command output
awk '{print $1,$2}' app.log
awk '/INFO/ {print $1,$2,$3,$4}' app.log
awk '/INFO/ {count++} END {print count}' app.log

## sed 
sed - Stream Editor
Used mainly for search and replace in text streams

## awk vs sed
| Feature             | sed                                      | awk                                                |
| ------------------- | ---------------------------------------- | -------------------------------------------------- |
| Full Form           | Stream Editor                            | Aho, Weinberger, Kernighan                         |
| Main Use            | Editing text (find, replace, delete)     | Processing structured text (columns, patterns)     |
| Works On            | Entire line                              | Fields/columns in a line                           |
| Programming Ability | Limited                                  | More powerful (variables, loops, conditions)       |
| Best For            | Quick substitutions                      | Data extraction & reporting                        |

## grep
grep - global regular expression print 
grep is a Linux/Unix command-line tool used to search for a pattern (text) inside files or command output
grep "error" logs.txt

## Linux Volume Management
