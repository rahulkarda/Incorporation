## set -euo pipefail 
-e → Exit on error
If any command fails → script stops immediately
Prevents silent failures

-u → Treat unset variables as error
If you use a variable that is not defined → script crashes
Avoids bugs like:
echo $NAME  # if NAME not set → error

-o pipefail → Catch pipeline errors

Normally:
cmd1 | cmd2
only cmd2 is checked

With pipefail:
If any command fails, script fails

## &>
Redirects both:
stdout (normal output)
stderr (error output)

/dev/null
Special file in Linux = black hole 
Anything sent here is discarded

## >&2
Send output to stderr (error stream)

## exit 1
Stops script
1 means failure
Useful for logging, debugging, and pipeline control

## Quick Notes
stdout (1) ───► normal output
stderr (2) ───► error output
> → stdout
2> → stderr
&> → both
>&2 → send output to stderr