# The Complete Bash Scripting Course

REPL - read eval print loop

Bash vs Shell vs Terminal
Shell - A program that interprets commands and talks to the OS (kernel). Examples: bash, sh, zsh, fish
Terminal - A UI application to interact with the shell. Examples: Terminal (Mac)
User → Terminal → Shell (bash) → Kernel → Hardware

Bash always exists in a folder

echo 
ls
pwd
touch
cd
rm

mv can be used to rewrite (it can overwrite existing file so be careful)

glob - *
wildcard
rm lesson-*.txt 
alias rm='rm -i'
history

ls -a (hidden file like .file.txt - will be shown)

cat filename
grep pattern filename
grep dave file - all instances
grep '^dave' file - starting with dave
grep 'dave$' file - ending with dave
  
Redirect
echo hello > file.txt (> overwrites)
echo a >> file.txt (>> appends)

grep -A1 b file.txt (grab b and one line after it)
grep -B1 b file.txt (grab b and one line before it)
grep -C1 b file.txt (grab b and one line above and below it for context)
grep -i dave file.txt (grab case insensitive dave)
grep -o '^d.' file.txt (grab only matching characters)
grep -oi '^d.' file.txt (grab only matching characters but case insensitive) (-oi == -io)
Order of flags doesn't matter

Pipeline
cat file | grep dave
cat file | grep dave | grep i

less file (paginate through data using up and down)

man ls (manual or documentation)
man man
man 1 cp (give info about section 1 of cp)

help
help history
help help 

which ls

type history (history is a shell built-in)
compgen -b (list all built-in commands of bash)

file *.txt

echo $PATH
echo $USER
echo $PWD
echo $SHELL
echo $HOSTNAME
echo $MACHTYPE

foo="Hello world"
echo foo
unset foo

uname
$(...)

ls -l
chomod +x script.sh

extension doesn't matter (can remove .sh if we have #!/bin/bash at the top)

for thing in foo bar 
do
    echo "hi"
done

bash -n file (Syntax checker)
echo $?

read -p 'Enter your name:' name
echo hello $name

name=$1

if [[ -n $1 ]]; then
    name=$1
else 
    read -p 'Enter your name' name
fi
echo "hello $name"

greet(){
local name - use local keyword for local variable
}

while [[ -f file.txt ]]; do
    echo File exists
    sleep 1
done

for thing in {1..5}; do
    echo "things is $thing"
done

for (( i = 0; i< max; i++ )); do
    echo "thing is $i"
done

