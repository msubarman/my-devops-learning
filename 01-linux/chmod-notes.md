# Chmod

'chmod' (Change Mode) is a linux command used to modify the permissions of files and directories.

In Linux these permissions are who can read, write and execute files and directories.

They are assigned to three categories of users:
- the owner (u = user)
- group (g = group)
- others (o = others)
- all (a = all)

Each user has a permission type and is assigned a numerical value: 

| Permission | Symbol | Numeric Value | Description |
|---|---|---:|---|
| Read | `r` | 4 | Allows reading file contents |
| Write | `w` | 2 | Allows modifying file contents |
| Execute | `x` | 1 | Allows executing a file |

## Challenge

Challenge: Create a file that only you can read/write, but others can only read. Document the command.

```bash
❯ ls
hello.sh  my-devops-learning
❯ cat hello.sh
#!/bin/bash
echo "Hello DevOps"
❯ chmod +x hello.sh
❯ ls
hello.sh  my-devops-learning
❯ ls -l
total 8
-rwxr-xr-x  1 subzero subzero   32 Dec  8 16:29 hello.sh
drwxr-xr-x 14 subzero subzero 4096 Nov 30 18:01 my-devops-learning
❯ sudo chown root:root hello.sh
❯ ls -l
total 8
-rwxr-xr-x  1 root    root      32 Dec  8 16:29 hello.sh
drwxr-xr-x 14 subzero subzero 4096 Nov 30 18:01 my-devops-learning
❯ sudo chown subzero:subzero hello.sh
❯ chmod 600 hello.sh
❯ ls -l
total 8
-rw-------  1 subzero subzero   32 Dec  8 16:29 hello.sh
drwxr-xr-x 14 subzero subzero 4096 Nov 30 18:01 my-devops-learning
❯ chmod 644 hello.sh
❯ ls -l
total 8
-rw-r--r--  1 subzero subzero   32 Dec  8 16:29 hello.sh
drwxr-xr-x 14 subzero subzero 4096 Nov 30 18:01 my-devops-learning
```

## Key Concepts

- When using the command 'ls -l' it displays the script file permissions. When first displayed it showed:
```bash
Output: -rwxr-xr-x  1 subzero subzero   32 Dec  8 16:29 hello.sh.
```
To break this down the notation permissions means: owner (rwx), group (r-x), others (r-x).

The owner has read, write and execute permissions, the group has read and execute permissions and others has read and execute permissions

- The command sudo chown was used to change ownership of the file from subzero to root, and also the command was used again to change the owner of the file from root to subzero.

- Using chmod 600 allows the owner to have full permissions of read, write and execute whilst groups and others have no permissions.

- Using chmod 644 completes the challenge creating a file only the user can read and write, but others can only read.


## What I Learned

- In this challenge I created a script to display "Hello DevOps" when executed. 
- Sudo gives elevated privileges and stands for super user do
- Permissions are usually given to protect sensitive files such as config files
