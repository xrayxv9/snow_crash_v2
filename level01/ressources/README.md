# Gargoyles

## Env Discovery 

Hello there, how have you been since level00 ?

Let's cut to the chase.

```bash
level01@snowcrash:~$ la
.bash_history  .bash_logout  .bashrc  .lesshst  .profile  README
level01@snowcrash:~$ cat README
Gargoyles never stop collecting.
```

Ok so nothing really interesting.
Once agains Gargoyles is only a pop culture ref and nothing really interesting

```bash
level01@snowcrash:~$ find / -user flag01 2> /dev/null
[...]
/sys/fs/cgroup/system.slice/gargoyle.service/memory.pressure
/home/flag01
```
There are way more thing, but the only things that seem interesting are those.
Because we can see gargoyle, which is in the README.
So the fact that we can see a .service is quite interesting,
It means we might get something by looking through the systemctl command.

## Research

Before anything the systemctl command alone will give us an interactive display.
we will search for the gargoyle service by typing `/gargoyle`
let's try the systemctl command:


```bash
level01@snowcrash:~$ systemctl
  gargoyle.service                                                                         loaded active running   Snow Crash level01 — Gargoyle dat>
```
ohohoh something quite interesting as a matter of fact.
our theory was once again correct.
let's try to see it's status.


## Results

```bash
level01@snowcrash:~$ systemctl status gargoyle.service
● gargoyle.service - Snow Crash level01 — Gargoyle data collector
     Loaded: loaded (/etc/systemd/system/gargoyle.service; enabled; preset: enabled)
     Active: active (running) since Fri 2026-12-18 10:02:41 UTC; 1h 33min ago
    Process: 657 ExecStart=/opt/snowcrash/level01/gargoyle kooda7puivaav1idi4f57q8iq0 (code=exited, status=0/SUCCESS)
   Main PID: 691 (kworker/0:1H)
      Tasks: 1 (limit: 2263)
     Memory: 236.0K (peak: 944.0K)
        CPU: 27ms
     CGroup: /system.slice/gargoyle.service
             └─691 /opt/snowcrash/level01/gargoyle kooda7puivaav1idi4f57q8iq0

Warning: some journal files were not opened due to insufficient permissions.
```

Ok so now we see that it is working we can go and check if..
Wait ?
isn't the flag right there ?
```bash
Process: 657 ExecStart=/opt/snowcrash/level01/gargoyle kooda7puivaav1idi4f57q8iq0 (code=exited, status=0/SUCCESS)
```

It couldn't be..
```bash
level01@snowcrash:~$ su level02
Password:
level02@snowcrash:/home/level01$ cd
level02@snowcrash:~$
```
..that easy..
Oh it was.
See you next time 😉
