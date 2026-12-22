# zigutils

note: Sorry for the already existing files in the initial commit. I created the repository a bit after starting the project.

## Usage

### ztrue:
To use `ztrue`, just type `ztrue` into your terminal. It will exit with exit code 0 and print nothing

Example:
```
[joe-schmoe@linux-pc ~]$ ztrue

[joe-schmoe@linux-pc ~]$ echo $?
0

[joe-schmoe@linux-pc ~]$
```


### zfalse
To use `zfalse`, just type `zfalse` into your terminal. It will exit with exit code 1 and print nothing.

Example:
```
[joe-schmoe@linux-pc ~]$ zfalse

[joe-schmoe@linux-pc ~]$ echo $?
1

[joe-schmoe@linux-pc ~]$
```


### zyes
To use `zyes`, you have to options

a) No inputs: type `zyes` into your terminal, and the command will infinitely write `yes` to stdout

b) One input: Type `zyes <text>` into your terminal, and the command will infinitely write the given text to stdout

To stop execution, press ^C (Ctrl + C, to those who don't know). I will give no examples because it'd be pointless trying to represent the output of a program that wrote 4.8 GiB to a file in 10 seconds. Any greater amount of arguments will result in usage text being printed

**WARNING**: as mentioned before, this thing is *fast*. Given about 10 seconds on a decently powerful computer, it will write almost 5 GiB of data. If you try to pipe it into a file, any attempt of opening the file *as it's being written to* will result in your system OOM-ing and the process being killed to stop the OOM


### zpwd
To use `zpwd`, type `zpwd` into your terminal. The result should be the path from `/` all the way to the directory you were in at the time of execution.

Example:
```
[joe-schmoe@linux-pc ~]$ zpwd
/home/joe-schmoe

[joe-schmoe@linux-pc ~]$
```


### zecho
`zecho` is oone of the simpler commands out there. To use it, type `zecho` into your terminal, followed by any number of space-separated arguments. Each "arg" will be written to stdout, and args will be separated by a newline/CRLF

Example:
```
[joe-schmoe@linux-pc ~]$ zecho Hello
Hello

[joe-schmoe@linux-pc ~]$ zecho Hello World
Hello
World

[joe-schmoe@linux-pc ~]$ zecho "Hello, World"
Hello, World

[joe-schmoe@linux-pc ~]$
```


### zcat
`zcat` is rather simple. You give it a file (or more), and it gives you their contents, written to stdout. Type `zcat` into your terminal, followed by the path(s) to one or more files. It will print the contents of the file, separated by a newline/CRLF

Example:
```
[joe-schmoe@linux-pc ~]$ zcat foo.txt
Foo. Foo? To foo or not to foo?
Something something something

[joe-schmoe@linux-pc ~]$ zcat bar.txt
Bar? Bar bar. Bar bar bar oder nar? 
A bunch of other thing
Blah blah blah, Dracula

[joe-schmoe@linux-pc ~]$ zcat foo.txt bar.txt
Foo. Foo? To foo or not to foo?
Something something something

Bar? Bar bar. Bar bar bar oder nar? 
A bunch of other thing
Blah blah blah, Dracula

[joe-schmoe@linux-pc ~]$
```
**NOTE**: On Unix-like systems, `zcat` also conventionally means decompress and print compressed files. Might cause naming issues. Feel free to modify the executable's name
