# HIRO

## Env discovery

```bash
level00@snowcrash:~$ ls -a
.  ..  .bash_history  .bash_logout  .bashrc  .cache  .gnupg  .lesshst  .profile  README  .viminfo
level00@snowcrash:~$ cat README
Hiro Protagonist. Last of the freelance hackers. Or so he thinks.
```

Nothing really interesting.
let's search for more

```bash
level00@snowcrash:~$ find / -user flag00 2>/dev/null
/home/flag00
/opt/snowcrash/level00/hiro
```

explanation.
find / -> we will search on all the directories of the computer.
-user flag00 -> we will be looking for something that the flag00 has controller over
2> /dev/null -> ignores all errors

let's see what the /opt/snowcrash/level00/hiro is

```bash
level00@snowcrash:~$ cd /opt/snowcrash/level00/
level00@snowcrash:/opt/snowcrash/level00$ ll
total 36
drwxr-xr-x  2 root   root     4096 Jun  9  2026 ./
drwxr-xr-x 18 root   root     4096 Jun  9  2026 ../
-r-sr-x---  1 flag00 level00 27112 Jun  9  2026 hiro*
```

We have an executable. (we see it through the x flag on the permission)
We have permissions over the file.
Therefore, we now have the main course for the first level.
Let's dig in.

## Research

```bash
level00@snowcrash:/opt/snowcrash/level00$ ./hiro
[*] Checking credentials...
[*] Access granted — welcome, flag00
flag00@snowcrash:~$ ls
total 12
drwxr-x--- 2 flag00 flag00 4096 Jan  1 00:00 .
drwxr-xr-x 22 root   root   4096 Jan  1 00:00 ..
-r-------- 1 flag00 flag00   32 Jan  1 00:00 .flag
-rwsr-x--- 1 flag00 level00  12288 Jan  1 00:00 hiro
flag00@snowcrash:~$ pwd
/home/flag00
flag00@snowcrash:~$ cat .flag
cat: permission denied
```

Ok now that is weird, we have a shell, that shows us the .flag but cat doesn't work.
Furthermore, the ls command is weird. 
I didn't put any flags on the command and still got the ls -la version.
Something else that is weird is that the ls -l command always aligns its outputs.
It kind of feels like they were printed and hard coded.

let's try something

```bash
flag00@snowcrash:~$ echo "hello"
echo "hello": command not found
flag00@snowcrash:~$ cd ..
cd ..: command not found
```

Ok so the cd command is a builtin so it shouldn't be not found.
Our main assumption at this point is that everything is hard coded.
let's see if we are right using the string command.

```bash
level00@snowcrash:/opt/snowcrash/level00$ strings -tx ./hiro  |less
   4246 whoami
   424d flag00
   4254 hostname
   425d SnowCrash
   4267 uname -a
   4270 uname
   4278 Linux SnowCrash 3.2.0-4-amd64 #1 SMP Debian 3.2.51-1 x86_64 GNU/Linux
   42c2 /home/flag00
   42d3 SHELL=/bin/bash
   42e3 HOME=/home/flag00
   42f5 USER=flag00
   4301 LOGNAME=flag00
   4310 PATH=/usr/local/bin:/usr/bin:/bin
   4332 TERM=xterm-256color
   4349 total 12
   4358 drwxr-x--- 2 flag00 flag00 4096 Jan  1 00:00 .
   4388 drwxr-xr-x 22 root   root   4096 Jan  1 00:00 ..
   43c0 -r-------- 1 flag00 flag00   32 Jan  1 00:00 .flag
   43f8 -rwsr-x--- 1 flag00 level00  12288 Jan  1 00:00 hiro
   4431 cat: permission denied
```

Well.. Well.. Well
who might that be.
Those are the command + results of the commands we typed in previously.

let's see if we can find something else.
```bash
   463e >@f2av5il02puano7naaf6adaf3a
```
here is something that awfully looks like a flag doesn't it ?

## Results

Let's try to put it as flag00
```bash
level00@snowcrash:/opt/snowcrash/level00$ su flag00
Password:
su: Authentication failure
```
Ok let's try directly as level01, because it has the role of flag00 so maybe this is the password for level01

```bash
level00@snowcrash:/opt/snowcrash/level00$ su level01
Password:
level01@snowcrash:/opt/snowcrash/level00$ cd
level01@snowcrash:~$
```
Well.
Congrats, see you next time.
