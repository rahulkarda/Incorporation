# Sublime Text Editor Setup

## Splitting your view into three columns - Sublime Text
Command + Option + 3

## Build System Setup
Tools > Build System 
{
  "cmd" : ["g++-15 $file_name -o $file_base_name && gtimeout 4s ./$file_base_name<inputf.in>outputf.in"], 
  "selector" : "source.c",
  "shell": true,
  "working_dir" : "$file_path"
}

