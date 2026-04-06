# Shell Scripting in One Shot

## Linux OS
A - Apps (Browser, Editor, Tools)
S - Shell (Interface between user and kernel)
K - Kernel (Talks to hardware)

Bourne - sh /bin/sh
Bourne Again Shell - bash /bin/bash
csh, ksh, fish

## Variable and Command subsitution
$name        # variable substitution
$(command)   # command substitution

name="rahul"
echo "Name is $name"
echo "Date is $(date)"

$0 - filename
$1 - first argument

## Comments in Bash
"#" is used for comments in Bash; multi-line comments are done using tricks like : ' ... '

## Why spaces matter in Bash
In Bash:
[ is actually a command
So it needs spaces like arguments

Wrong:
if[$age -ge 18]

Correct:
if [ "$age" -ge 18 ]

## Conditionals
for (( num=1; num <=5; num++ ))
do 
    echo "test"
done

while (( condition ))
do 

done

## Functions
function backup(){

}

backup 

## Error Handling
stdout (1) ───► normal output
stderr (2) ───► error output
> → stdout
2> → stderr
&> → both
>&2 → send output to stderr

## Makefile
A Makefile is a special file used with the tool make to automate tasks, especially building code (compiling, linking, testing, deploying, etc.)

Simple Definition

A Makefile defines:
what to do (tasks/commands)
when to do it (dependencies)

Think of it like:
“If this file changes → run these commands”

A Makefile is used with the make tool to automate build and workflow tasks. It defines targets, dependencies, and commands, allowing efficient execution by only rebuilding what has changed. It’s widely used in build systems and DevOps automation

DevOps Example
build:
	docker build -t myapp .

run:
	docker run -p 8080:8080 myapp

clean:
	docker rm -f myapp || true

Run:
make deploy

## PHONY
.PHONY is used to declare that a target is not a real file, but just a command/action
.PHONY: docker-build docker-run

## What is 2>&1?
Redirect stderr (2) to wherever stdout (1) is going

## /dev/null (Black hole)
command > /dev/null 2>&1
Ignore all output

## grep & awk
grep is used for pattern-based searching in files, while awk is used for advanced text processing like column extraction and calculations

## cat app.log | grep "ERROR" | awk '{print $1, $2}' >> errors.txt
The pipe | means:
“Take the output (stdout) of the left command and pass it as input (stdin) to the right command”
app.log
   ↓ (cat)
All lines
   ↓ (grep)
Only ERROR lines
   ↓ (awk)
First 2 columns
   ↓ (>>)
Stored in errors.txt
The pipe | takes the output of one command and feeds it as input to the next, allowing chaining of commands like filtering with grep and processing with awk in a single flow

## -f Flag (Follow Mode)
Most common usage:
tail -f app.log

Means:
Continuously watch the file as it grows (real-time logs)

What happens:
Shows last few lines of file
Then keeps listening 
Prints new lines as they are added

Kubernetes logs
kubectl logs -f pod-name
Stream logs of a running pod

Docker logs
docker logs -f container-id

Combine with grep 
tail -f app.log | grep "ERROR"
Live error monitoring

## Most Common Linux Commands
- Processes
ps aux              # list processes
top / htop          # live monitoring
pgrep nginx         # get PID
kill <PID>          # stop process
kill -9 <PID>       # force kill

- Memory
free -h             # RAM usage
vmstat              # detailed stats

- Disk
df -h               # disk space
du -sh *            # folder sizes

- Network
ip a                # IP address
ping google.com     # connectivity
ss -tulnp           # open ports

- Files
ls -l               # list files
cat file.txt        # view file
find . -name file   # search file

- Logs
tail -f app.log     # live logs
grep "ERROR" file   # search logs

- System
uname -a            # OS info
lscpu               # CPU info
uptime              # system load

- User/Permissions
whoami              # current user
chmod 755 file      # permissions
chown user:group f  # ownership

- Debug Flow (1-liner)
top → free -h → df -h → ps aux | grep app → tail -f logs