# 8086_assembly_programs
# 8086 Assembly Programs — DOSBox Setup & Run Guide

These are 8086/8088 assembly (`.asm`) programs written for MASM/TASM, meant to
be assembled and run inside **DOSBox**, since a modern Ryzen 3 (64-bit)
machine cannot natively run 16-bit MS-DOS `.exe` files.

This repo only contains the source `.asm` files (with a question comment
added at the top of each). The assembler/linker tools (`MASM.EXE`,
`TASM.EXE`, `LINK.EXE`, `DEBUG.EXE`, etc.) are **not** included here — you'll
need your own copies of those (the same ones you already used in your
`C:\8086` folder), since they're DOS executables, not source code.

---

## 1. Install DOSBox

1. Download DOSBox from https://www.dosbox.com/ (works fine on any x86-64
   Windows/Linux/Mac machine, including Ryzen 3 — DOSBox emulates an old x86
   PC in software, so your CPU architecture doesn't matter).
2. Install it normally.

## 2. Set up your folder

Keep your original working folder structure, e.g.:

```
C:\8086\
  MASM.EXE  (or TASM.EXE)
  LINK.EXE
  DEBUG.EXE
  e1.asm
  e2.asm
  hello.asm
  ...
```

Copy all the `.asm` files from this repo into that same `C:\8086` folder
(alongside your MASM/TASM/LINK tools), replacing the old copies if you like —
only a comment line was added at the top of each file, nothing else changed.

## 3. Mount the folder in DOSBox

Open DOSBox and mount `C:\8086` as a DOSBox drive (commonly drive `C:`):

```
mount c C:\8086
c:
```

> If DOSBox is slow to type in, you can create a `dosbox.conf`/autoexec
> section with these two lines so it mounts automatically on startup.

## 4. Assemble, link, and run a program

### Using MASM

```
MASM e1.asm;
LINK e1.obj;
e1
```

- `MASM e1.asm;` — assembles `e1.asm` → produces `e1.obj` (the trailing `;`
  skips all the extra prompts for listing/cross-reference files).
- `LINK e1.obj;` — links `e1.obj` → produces `e1.exe`.
- `e1` — runs the resulting `.exe`.

### Using TASM (same idea, slightly different syntax)

```
TASM e1.asm
TLINK e1.obj
e1
```

(If you only have `LINK.EXE` and not `TLINK.EXE`, use `LINK e1.obj;` same as
above — TASM produces `.obj` files compatible with MASM's `LINK.EXE`.)

### Repeat for each file

Just swap the filename, e.g.:

```
MASM hello.asm;
LINK hello.obj;
hello
```

```
MASM twlv.asm;
LINK twlv.obj;
twlv
```

## 5. Notes

- Programs that use `int 21h, ah=01h` (single-key read) or `ah=0Ah`
  (buffered string read) will pause and wait for keyboard input — type the
  requested value/string and press Enter (or just the key, for single-char
  reads) when prompted.
- If MASM/LINK complain about "Cannot find file", double check you're in the
  mounted `C:\8086` directory (`cd` command / `dir` to confirm files exist).
- You can use `DEBUG.EXE` (already in your folder) to step through the
  generated `.exe` at the instruction level if you want to trace registers:
  ```
  DEBUG e1.exe
  -t          (trace one instruction)
  -r          (show registers)
  -g          (run to completion)
  ```
- To skip re-typing assemble/link commands every time, you can write a
  simple batch file, e.g. `RUN.BAT`:
  ```
  MASM %1.asm;
  LINK %1.obj;
  %1
  ```
  then just run: `RUN e1`

## 6. Program list

| File | Task |
|---|---|
| e1.asm | Read MMDD date, display next date |
| e2.asm | Read birth date, calculate age as of Oct 1 2025 |
| e3.asm | Find middle letter of family name & its occurrence count |
| e4.asm | Divide two 2-digit numbers, show quotient & remainder |
| e5.asm | Multiplication table of 5 up to N*5 |
| e6.asm | Count uppercase/lowercase letters in a string |
| e7.asm | Convert 4-digit decimal number to BCD |
| e8.asm | Reverse digits of a 2-digit number & show hex value |
| e9.asm | Pack a 9-bit binary string into octal (groups of 3) |
| e10.asm | Toggle case of a string & encrypt it with a shift |
| eight.asm | Read N, M, and a string; show first M characters |
| elvn.asm | Display a string and its reverse |
| five.asm | Average of numbers in an array |
| for.asm | 8-bit binary string → XS3 code or Gray code |
| four.asm | Sum of numbers in an array |
| hello.asm | Display "hello" |
| new.asm | Read a string and display it |
| nine.asm | Toggle case of string, then toggle alternate letters |
| seven.asm / SVN.ASM | Celsius to Kelvin conversion |
| six.asm | Find largest number in an array |
| ten.asm | Count occurrences of first character in a string |
| thirt.asm | Pass/fail & grade from CEE + ESE marks |
| three.asm | 8-bit binary string, parity (modulo-2 sum) |
| to.asm | Display hex representation of a number |
| twlv.asm | Palindrome check |
| two.asm | Display two given numbers |
