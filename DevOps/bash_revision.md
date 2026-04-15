# Changing to bash shell 
echo $SHELL
which bash
/bin/bash to change to bash
/bin/zsh to change to zsh

## Script
Script is a text file with commands 

## Permission to execute file
chmod +x file
ls -l to check file perms

## Extension
.sh
No need for extension

## To use Bash without extension
#!/bin/bash
First line is not interpreted as a comment

## Variables
name="rahul"

## Reference variable
name="rahul"
echo $name
echo "$name" 
same thing

## Need for $
ls="hello"
doing ls will just print contents of directory
doing $ls will tell the interpreter to use the variable ls

## Printing variable with no assigned value
echo $nonexistentvariable
will be treated as empty variable

## Storing output of a command
file=$(ls)
command substitution: Bash executes ls in a subshell, captures its output, and assigns it to file

## What is a subshell?
A subshell is a child shell process spawned by the current shell

Runs commands in isolation
Has its own environment
Changes inside it don’t affect the parent shell

## date
echo date
now=$(date)

## System variables
$USER
$SHELL
env will give all system variables

## expr
expr 30 + 10 will give 40 (-,/ works same)
expr 30 * 3 won't work, as * is a wildcard
we can escape using \
expr 30 \* 3 will give 90

expr $age + 5 works

## Conditionals
if [[ $mynum -eq 200 ]] 
then 
    echo "number equals 200"
else 
    echo "number not equal to 200"
fi

## String vs Number equality check
-eq → numeric comparison
== → string comparison

Numbers → -eq, -gt, -lt
Strings → ==, !=

## if-elif-else ladder
if [ condition1 ]; then
    # code if condition1 is true

elif [ condition2 ]; then
    # code if condition2 is true

elif [ condition3 ]; then
    # more conditions...

else
    # code if none of the above conditions are true
fi

## Check if file exists
if [[ -f file ]]
then 
    echo "file exists"
else 
    echo "file doesn't exists"
fi

## File test operators
-f → Regular File Check
-d → Directory Check
-s → Check non-empty file

## which Command 
Finds the location of a command/executable in your system
To check if command exists

which ls
/bin/ls

Better Alternative
type command_name
More powerful than which

Example:
type cd

Output:
cd is a shell builtin

## Script to install a package htop if it doesn't exist
```#!/bin/bash
command=/usr/bin/htop

if [[ -f $command ]]
then
    echo "Command exists..."
else
    echo "Command doesn't exist, installing it..."
    sudo apt update && sudo apt install -y htop
fi

$command
```

## Check if a command exists
command -v 

Checks if a command exists and returns its path (if available)

command -v ls
/usr/bin/ls

command -v top
/usr/bin/top

## test command
if [ ] is a test command (means it is equal to if test -f file)
if [[ ]] is in built in bash, not a command

## Manual for commands
man test
man ls

## Exit code
```
0 - success
2 - error (any non zero is error)
$? - gives the status of last executed command

exit 1
Used in CI/CD to fail pipelines
exit will stop the script
```

## Redirect
> - overwrite
>> - append
2> - overwrite error output
2>> - append error output
2>&1 - Redirect stderr (2) to same place as stdout (1)

## while loop

while [[ -f file ]] 
do
    echo "file exists"
done

part 8 continue ...


