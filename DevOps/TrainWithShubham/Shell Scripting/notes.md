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