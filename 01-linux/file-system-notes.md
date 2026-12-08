# File System Notes

My Top 5 Essential Linux Commands to navigate the file system, inspect files and troubleshoot systems.


## Command #1

`ls` - the 'ls' command Lists directory contents

Shows files and directories in your current location

Examples
```bash
❯ ls
Linux_Project  all_outputs.txt  bandit26.sshkey  error.txt  example.txt  greet.sh  hello.txt  input.txt  output.txt  set_permissions.sh  test.sh
❯ ls -h
Linux_Project  all_outputs.txt  bandit26.sshkey  error.txt  example.txt  greet.sh  hello.txt  input.txt  output.txt  set_permissions.sh  test.sh
```
## Command #2

`cd` - allows you to Change Directories

cd is used to Navigate through the file system.

Examples
```bash
❯ cd Linux_Project
❯ pwd
/home/ubuntu/Linux_Project
❯ cd ~
❯ pwd
/home/ubuntu
❯ cd ~/Linux_Project/Project_Bandit16
❯ pwd
/home/ubuntu/Linux_Project/Project_Bandit16
 ~/Linux_Project/Project_Bandit16    
```
## Command #3

`cat` - concatenate and display file contents

Used to read, display and combine the contents of files directly in the terminal

Examples
```bash
❯ ls
Linux_Project  all_outputs.txt  bandit26.sshkey  error.txt  example.txt  greet.sh  hello.txt  input.txt  output.txt  set_permissions.sh  test.sh
❯ cat input.txt
This is a test file
❯ cat output.txt
This is a test file
This is yet another test file
❯ cat all_outputs.txt
ls: cannot access 'nonexistent': No such file or directory
Linux_Project:
hello.txt
```
## Command #4

`grep` - allows you to search text

Search for specific words or patterns inside files

Examples
```bash
❯ ls
Linux_Project  all_outputs.txt  bandit26.sshkey  error.txt  example.txt  greet.sh  hello.txt  input.txt  output.txt  set_permissions.sh  test.sh
❯ cat output.txt
This is a test file
This is yet another test file
❯ grep test output.txt
This is a test file
This is yet another test file
❯ grep -i this output.txt
This is a test file
This is yet another test file
```
As you can see the command grep is used on file output.txt to search for the specific word test. In the second example the -i is used to ignore lower case or upper case.

## Command #5

`find` - Find files and directories

Search for files based on names, types and other properties

Examples
```bash
❯ ls
README.txt  example.txt  example_folder2
❯ find . -name "README.txt"
./README.txt
❯ find . -type f
./example.txt
./README.txt
❯ find . -type d
.
./example_folder2
 ~/example_folder   
```

As you can see the 'find' command is very useful to search for files. In this case -type f and -type d is used to find files and directories respectively.

## What I Learned

These commands form the foundation of working with Linux systems. They are particularly important for navigating, inspecting configuration files, troubleshooting, locating resources and managing system tasks.

## Your Notes

- 'cat' command is useful for inspecting config files, reading scripts, settings or log files. One thing to note since 'cat' is used primarily for file contents, it is better to use the 'less' or 'tail' command for larger files.
