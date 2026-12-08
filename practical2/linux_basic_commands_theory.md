# Basic Commands of Linux OS

This document covers the theoretical concepts, syntax, and commonly used options for basic Linux command-line operations: Navigation, File Manipulation, Viewing, and Command Information utilities.

## 1. Navigation Commands

### `ls` (List Directory Contents)
The `ls` command is used to list files and directories within the file system.
* **Syntax:** `ls [OPTIONS] [FILE/DIRECTORY]`
* **Common Options:**
  * `-l` : Long listing format (displays permissions, owner, group, size, and modification date).
  * `-a` : Lists all files, including hidden files starting with a dot (`.`).
  * `-h` : Human-readable file sizes (e.g., KB, MB, GB) when used with `-l` (`ls -lh`).
  * `-R` : Recursively lists subdirectories.
  * `-t` : Sorts files by modification time, newest first.

### `cd` (Change Directory)
The `cd` command is used to navigate between directories in the terminal.
* **Syntax:** `cd [DIRECTORY]`
* **Common Shortcuts & Options:**
  * `cd ~` or `cd` : Navigates to the current user's home directory.
  * `cd ..` : Moves one level up to the parent directory.
  * `cd -` : Switches back to the previous working directory.
  * `cd /` : Navigates to the root directory.
  * `-L` : Follow symbolic links (default behavior).
  * `-P` : Use the physical directory structure without following symbolic links.

## 2. File Manipulation Commands

### `cp` (Copy Files and Directories)
The `cp` command copies files or directories from a source path to a destination path.
* **Syntax:** `cp [OPTIONS] SOURCE DESTINATION`
* **Common Options:**
  * `-r` or `-R` : Copies directories recursively.
  * `-i` : Interactive mode; prompts before overwriting an existing file.
  * `-v` : Verbose mode; displays the files being copied.
  * `-u` : Update; copies only when the source file is newer than the destination file.

### `mv` (Move or Rename Files and Directories)
The `mv` command moves files/directories to a new location or renames them in place.
* **Syntax:** `mv [OPTIONS] SOURCE DESTINATION`
* **Common Options:**
  * `-i` : Interactive mode; asks for confirmation before overwriting.
  * `-f` : Force move by overwriting destination files without prompting.
  * `-v` : Verbose mode; explains what is being done.
  * `-n` : No-clobber; prevents overwriting an existing file.

### `rm` (Remove Files or Directories)
The `rm` command permanently deletes files and directories from the file system.
* **Syntax:** `rm [OPTIONS] FILE/DIRECTORY`
* **Common Options:**
  * `-r` or `-R` : Recursively removes directories and their contents.
  * `-f` : Force removal without prompting for confirmation (ignores nonexistent files).
  * `-i` : Prompts before every removal.
  * `-v` : Verbose mode; lists each file as it is removed.

## 3. Viewing Commands

### `cat` (Concatenate and Display Files)
The `cat` command reads files sequentially and prints their entire content to the standard output.
* **Syntax:** `cat [OPTIONS] [FILE]`
* **Common Options:**
  * `-n` : Numbers all output lines.
  * `-b` : Numbers only non-blank output lines.
  * `-s` : Squeezes multiple adjacent empty lines into a single blank line.
  * `-E` : Displays a `$` symbol at the end of each line.

### `less` (View File Contents Page by Page)
The `less` command opens a file in an interactive pager, allowing forward and backward navigation without loading the entire file into memory.
* **Syntax:** `less [OPTIONS] [FILE]`
* **Common Options & Controls:**
  * `-N` : Displays line numbers.
  * `-S` : Chops long lines instead of wrapping them.
  * `-i` : Ignores case during searches.
  * *Interactive Keys:* `Space` (next page), `b` (previous page), `/pattern` (search forward), `q` (quit).

## 4. Command Information Utilities

### `whereis` (Locate Binary, Source, and Manual Pages)
The `whereis` command locates the binary executable, source code, and manual page files for a specified command.
* **Syntax:** `whereis [OPTIONS] COMMAND`
* **Common Options:**
  * `-b` : Searches only for binaries.
  * `-m` : Searches only for manual sections.
  * `-s` : Searches only for sources.

### `whatis` (Display One-Line Manual Page Descriptions)
The `whatis` command searches the manual page names and displays a brief, one-line description of the specified command.
* **Syntax:** `whatis [OPTIONS] COMMAND`
* **Common Options:**
  * `-w` : Interprets the keyword as a wildcard pattern.
  * `-r` : Interprets the keyword as a regular expression.
  * `-l` : Does not trim output to the terminal width.