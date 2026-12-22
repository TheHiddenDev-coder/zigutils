# zigutils

note: Sorry for the already existing files in the initial commit. I created the repository a bit after starting the project.

## Usage

### ztrue:
To use `ztrue`, just type `ztrue` into your terminal. It will exit with exit code 0 and print nothing
Example:
```
````
```
[joe-schmoe@linux-pc ~] ztrue

[joe-schmoe@linux-pc ~] echo $?
0
[joe-schmoe@linux-pc ~]
```

### zfalse
To use `zfalse`, just type `zfalse` into your terminal. It will exit with exit code 1 and print nothing.

### zyes
To use `zyes`, you have to options
a) No inputs: type `zyes` into your terminal, and the command will infinitely write `yes` to stdout
b) One input: Type `zyes <text>` into your terminal, and the command will
