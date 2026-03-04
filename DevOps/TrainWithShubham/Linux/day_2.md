# Commands

ls - list , ls -l - list network
cd - change directory
pwd - print working directory
mkdir - create directory
rm - remove file, rmdir rm -r - remove directory
cat - prints content of file, zcat - prints contents of zip file
touch - create a file
head - first 10 lines
tail - last 10 lines, tail -f - last part of a file and keeps updating in real-time (Used for logs)
less more - read large files page by page
more is a basic pager that allows forward-only navigation, while less is an advanced pager that supports backward navigation, searching, and better log analysis. In production, we typically use less

cp - copy, cp -r source target - copy directory
mv - move file or directory, can also be used to rename
wc filename - word count

Link:
A link is just another way to reference a file
If the original file is deleted, which link survives?
Hard link → survives
Soft link → breaks
cut
tee
clear
diff


ssh
df
du
ps
top
fuser
kill
nohup - nohup = No Hang Up
It runs a command so it continues running even after you close the terminal or SSH session
nohup python app.py &
By default, output goes to: nohup.out
free
vmstat

