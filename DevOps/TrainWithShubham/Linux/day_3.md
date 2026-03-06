# User and Files Management

## System Level
uname
uptime
date
who, whoami
which
id 
sudo
shutdown
reboot
apt - package manager for ubuntu
yum - another package manager for centos
dnf - fedora package manager
pacman 
portage - gentoo package manager

sudo apt-get update && sudo apt-get install nginx
Meaning:
Update package list
If successful → install nginx

## User and Group Management Commands
useradd -m name - add a user
passwd name - change password
exit - exit user
cat /etc/passwd -  list of all user
su name - switch user
userdel name - delete user
gpasswd -a user group - adds user to group, -M for adding multiple users
cat /etc/group - list of all groups
groupdel - delete group

## File Permission Commands
umask 
ls -l
chmod
chown
chgrp

drwxrwxr-x
d - directory
r - read
w - write
x - execute
ugo
7 - rwx
5 - rx
3 - wx
r - 4, w - 2, x - 1

## Compression Commands
zip
gunzip
gzip
tar
untar

## File Transfer Commands
scp - secure copy
rsync - remote sync
