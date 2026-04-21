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

## grep
release_file=/etc/os-release
grep -q "Arch" $release_file (-q : quiet mode)

## || 
grep -q "Debian" $release_file || grep -q "Ubuntu" $release file

## &&
sudo apt update && sudo apt upgrade -y

## Ubuntu System Update Command
Command	            Purpose
apt update	        Refresh package list
apt upgrade	        Upgrade without removing packages
apt full-upgrade	Upgrade + resolve dependencies (may remove/install) [replacement for dist-upgrade]

## for loop
for i in {1..10}
do
  echo $i
done

for file in logfiles/*.log
do
  tar -czvf $file.tar.gz $file
done
Loop iterates over log files and compresses each using tar

## Filesystem Hierarchy Standard (FHS)
The Filesystem Hierarchy Standard (FHS) recommends /usr/local/bin as the appropriate location for locally installed scripts and programs managed by administrators
Once a script is moved to a system directory like /usr/local/bin, it is recommended to change ownership to root to prevent unauthorized modifications by non-privileged users

File Extensions: In Linux, file extensions like .sh are optional
Using the shebang (#!/bin/bash) at the start of your script tells the system which interpreter to use, allowing you to run scripts simply by typing their name 

Understanding $PATH: The shell finds executables by searching through the directories listed in your $PATH environment variable 
By placing your scripts in a folder already in your $PATH (like /usr/local/bin), you can execute them from anywhere in the terminal without specifying the full file path

Customizing $PATH: If you ever need to add a custom directory to your $PATH, you can use the export command to prepend the new directory to your current variable

## Data Streams
stdout - command executed successfully, printed to console (ls)
stderr - failed command printing to console (ls /nonexistent)

stdin (0) → input stream
stdout (1) → normal output
stderr (2) → error output

command > out.txt or command 1> out.txt     # stdout
command 2> err.txt     # stderr
command < in.txt       # stdin
command1 | command2    # pipe
command > out.txt 2>&1 or command &> output.txt # both stdout + stderr

## tail -f app.log
Use case: monitor logs live (e.g., server, errors)

## Functions
check_exit_status() {
  if [ $? -eq 0 ]; then
    echo "Success"
  else
    echo "Failed"
  fi
}

## Case Statements
case "$var" in
  1) command ;;
  2) commands ;;
  *) default_commands ;;
esac

## Scheduling Jobs
1. at command
Used to schedule a one-time job at a specific time in the future.

Syntax:
at <time>
at 10:32 -f script.sh

Example:
at 10:30
echo "Hello" > file.txt
<Ctrl + D>

atq        # list scheduled jobs
atrm <id>  # remove a job

2. CRON Jobs
A cron job is used to schedule recurring tasks at specific times
* * * * * command
| | | | |
| | | | └─ Day of week (0–7)
| | | └── Month (1–12)
| | └─── Day of month (1–31)
| └──── Hour (0–23)
└───── Minute (0–59)

crontab -e (to edit the cron job)

Example:
0 10 * * * /path/to/script.sh
Runs daily at 10:00 AM

Special shortcuts:
@reboot   # run at startup
@daily    # once a day
@hourly   # every hour

## Arguments
Arguments are values passed to a script or command.

Accessing arguments:
$0  # name of the script or command being executed
$1  # first argument
$2  # second
$@  # all arguments
$#  # number of arguments

## Backup Script
rsync 
Used to efficiently copy/sync files and directories between locations (local or remote)

Basic syntax:
rsync [options] source destination

Common example:
rsync -av folder/ /backup/folder/
-a → archive (preserves permissions, etc.)
-v → verbose

Remote copy:
rsync -av file.txt user@host:/path/

Useful options:
--delete → remove extra files in destination
-z → compress during transfer
--progress → show progress
--dry-run → simulates the rsync operation to preview changes safely before execution

## Customize Bash Prompt (PS1) 
PS1 controls how your terminal prompt looks
PS1 is an environment variable used to customize the Bash prompt with dynamic info like user, host, and directory, including colors

echo $PS1

Basic example:
PS1="> "

Common placeholders:
\u  # username
\h  # hostname
\w  # current directory
\$  # $ (user) or # (root)

Example prompt:
PS1="\u@\h:\w\$ "

Output:
rahul@machine:/home$ 

Add colors:
PS1="\[\e[32m\]\u@\h:\w\$\[\e[0m\] "
\e[32m → green
\e[0m → reset

Make permanent:
Add to:
~/.bashrc

## Jobs in Linux
fg and bg in Linux 
Used for job control (managing running/suspended processes)

bg (background)
Resumes a stopped job in the background
bg %1

fg (foreground)
Brings a background/suspended job to the foreground
fg %1

Example flow:
sleep 100      # run command
Ctrl + Z       # suspend it
bg             # run in background
fg             # bring back to foreground

Check jobs:
jobs

## Bash Tricks
Show a directory listing when using 'cd'
function cd() {
    new_directory="$*";
    if [ $# -eq 0 ]; then
        new_directory=${HOME};
    fi;
    builtin cd "${new_directory}" && /bin/ls -lhF --time-style=long-iso --color=auto --ignore=lost+found
}

Universal Extract
function extract () {
  if [ -f $1 ] ; then
    case $1 in
      *.tar.bz2)   tar xjvf $1    ;;
      *.tar.gz)    tar xzvf $1    ;;
      *.tar.xz)    tar xvf $1    ;;
      *.bz2)       bzip2 -d $1    ;;
      *.rar)       unrar2dir $1    ;;
      *.gz)        gunzip $1    ;;
      *.tar)       tar xf $1    ;;
      *.tbz2)      tar xjf $1    ;;
      *.tgz)       tar xzf $1    ;;
      *.zip)       unzip2dir $1     ;;
      *.Z)         uncompress $1    ;;
      *.7z)        7z x $1    ;;
      *.ace)       unace x $1    ;;
      *)           echo "'$1' cannot be extracted via extract()"   ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}