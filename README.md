# Shell Scripting Documentation

This document provides a detailed explanation of the shell scripts files. It covers the purpose of each script, a breakdown of the code, and an explanation of the specific commands used (like `awk`, `grep`, `find`, etc.).

## Script Analysis

### 1. `01_variable.sh`
- **Purpose**: Demonstrates how to define and use variables in Bash.
- **Key Concepts**:
  - `var="value"`: Assigning a string to a variable.
  - `$var` or `${var}`: Accessing the value of a variable.
  - `$(hostname)`: Command substitution to store the output of a command.

### 2. `02_sum.sh`
- **Purpose**: Performs simple addition of two numbers.
- **Key Concepts**:
  - `$((a + b))`: Arithmetic expansion for performing math operations.

### 3. `03_gitinstall.sh`
- **Purpose**: Checks the operating system and installs Git accordingly.
- **Key Concepts**:
  - `uname`: Prints system information (OS kernel name).
  - `if [ ... ]; then ... elif ...; else ...; fi`: Conditional statements to check OS type (Linux vs Darwin/macOS).
  - `yum` / `brew`: Package managers for installing software.

### 4. `04_division.sh`
- **Purpose**: Demonstrates division and multiplication.
- **Key Concepts**:
  - `$((x/y))`: Integer division.
  - `$((x*y))`: Multiplication.

### 5. `05_key_value_pair.sh`
- **Purpose**: Shows how to use associative arrays (dictionaries).
- **Key Concepts**:
  - `declare -A myArray`: Declares an associative array.
  - `myArray=( [key]=value ... )`: Initialization.
  - `${myArray[key]}`: Accessing values by key.

### 6. `06_array.sh`
- **Purpose**: Demonstrates indexed arrays.
- **Key Concepts**:
  - `array=( val1 val2 ... )`: Creating an array.
  - `${array[@]}`: Accessing all elements.
  - `${#array[*]}`: Getting the length of the array.
  - `array+=(value)`: Appending to an array.

### 7. `07_if_else.sh`
- **Purpose**: Uses `if-else` logic to categorize age.
- **Key Concepts**:
  - `read -p "prompt" var`: Reads user input into a variable.
  - `-ge`: "Greater than or equal to" comparison operator.

### 8. `08_loop.sh`
- **Purpose**: Simple `for` loop iteration.
- **Key Concepts**:
  - `for i in {1..10}`: Loops from 1 to 10.
  - `do ... done`: Block of code to execute.

### 9. `09_biggest_file.sh`
- **Purpose**: Finds the top 5 largest files in a given directory.
- **Code Breakdown**:
  ```bash
  du -ah $path | sort -hr | head -n 5 > /filesize.txt
  ```
- **Commands**:
  - **`du -ah`**: Disk Usage. `-a` (all files), `-h` (human-readable sizes like K, M, G).
  - **`sort -hr`**: Sorts lines. `-h` (human numeric sort), `-r` (reverse order, largest first).
  - **`head -n 5`**: Takes the first 5 lines.
  - **`>`**: Redirects output to a file.

### 10. `10_deletelog.sh`
- **Purpose**: Deletes files older than 30 days in a specified directory.
- **Code Breakdown**:
  ```bash
  find $path -mtime +30 -delete
  ```
- **Commands**:
  - **`find`**: Searches for files.
  - **`-mtime +30`**: Modification time greater than 30 days.
  - **`-delete`**: Deletes the found files.
  - **`$?`**: Exit status of the last command (0 means success).

### 11. `11_docker_service_check.sh`
- **Purpose**: Checks if Docker is active; starts it if not.
- **Code Breakdown**:
  ```bash
  systemctl status docker | awk 'NR==3 {print}' | cut -d ':' -f 2 | cut -d '(' -f 1
  ```
- **Commands**:
  - **`systemctl status`**: Checks service status.
  - **`awk 'NR==3 {print}'`**: `NR==3` selects the 3rd line.
  - **`cut -d ':' -f 2`**: Splits by colon and takes the 2nd field.

### 12. `12_service_status_check.sh`
- **Purpose**: Checks status of a user-provided service.
- **Key Concepts**:
  - `[ -z $var ]`: Checks if a string is empty.

### 13. `13_calculator.sh`
- **Purpose**: Interactive calculator.
- **Key Concepts**:
  - `case $choice in ... esac`: Switch-case statement for menu selection.

### 14 - 17. Functions (`14` - `17_function...`)
- **Purpose**: Demonstrates defining functions, passing arguments (`$1`, `$2`), returning values, and code reusability.
- **Key Concepts**:
  - `local var`: scoping variables to the function.

### 18. `18_track_running_mysql.sh`
- **Purpose**: Connects to MySQL and displays the process list with coloring.
- **Code Breakdown**:
  - Uses `mysql` command with flags `-e` to execute a query.
  - Uses `awk` extensively for text formatting and coloring.
  - **`awk` logic**:
    ```awk
    printf cyan $1 reset "\t" ...
    ```
    This prints specific columns (`$1`, `$2`) in different colors defined as variables (`cyan`, `reset`).

### 19. `19_count_errorfailure_per_day.sh`
- **Purpose**: Counts occurrences of "ERROR" in `app.log`.
- **Code Breakdown**:
  ```bash
  grep "ERROR" app.log | awk '{print $1}' | sort | uniq -c
  ```
- **Commands**:
  - **`grep "ERROR"`**: Filters lines containing "ERROR".
  - **`awk '{print $1}'`**: extracting the first column (likely the date).
  - **`sort`**: Sorts the dates.
  - **`uniq -c`**: Counts unique occurrences.

### 20. `20_check_CSV_has_expected_columns.sh`
- **Purpose**: Checks the number of columns in a CSV file.
- **Code Breakdown**:
  ```bash
  awk -F',' '{print NF; exit}' fakefriends.csv
  ```
- **Commands**:
  - **`awk -F','`**: Sets the field separator to comma.
  - **`NF`**: Number of Fields (columns) in the current line.
  - **`exit`**: Stops after the first line.

### 21. `21_safely_delete_file_older_than_30_days.sh`
- **Purpose**: Deletes files older than 30 days in `/data/logs`.
- **Commands**:
  - Similar to script 10, but uses `-print` to show what is being deleted.

---

## Deep Dive: Key Commands Explained

### **`awk`** (Aho, Weinberger, and Kernighan)
`awk` is a powerful text processing tool used for pattern scanning and processing. It treats data as records (lines) and fields (columns).
- **Usage in your scripts**:
  - **`awk '{print $1}'`**: Prints the first column of each line (default separator is whitespace).
  - **`awk -F','`**: Specifies comma as the separator (useful for CSVs).
  - **`NR==3`**: Operates only on the 3rd Record (line).
  - **`NF`**: a variable holding the Number of Fields (columns) in the current line.
  - **`printf`**: Formatted printing (like C's printf), used for coloring in script 18.

### **`grep`** (Global Regular Expression Print)
`grep` searches for specific patterns within files.
- **Usage in your scripts**:
  - **`grep "ERROR" app.log`**: Searches for the string "ERROR" in the file `app.log`.

### **`cut`**
`cut` removes sections from each line of files.
- **Usage in your scripts**:
  - **`cut -d ':' -f 2`**: Uses colon as a delimiter and extracts the 2nd field.

### **`find`**
`find` searches for files in a directory hierarchy.
- **Usage in your scripts**:
  - **`find $path -mtime +30`**: Finds files modified more than 30 days ago.
  - **`-delete`**: Action to delete the found files.
  - **`-type f`**: Restricts search to files (ignoring directories).

### **`du`** (Disk Usage)
`du` estimates file space usage.
- **Usage in your scripts**:
  - **`du -ah`**: Shows size of all files (`-a`) in human-readable format (`-h`).

### **`sort`**
`sort` sorts lines of text files.
- **Usage in your scripts**:
  - **`sort -hr`**: Sorts numbers human-readably (so 1G > 500M) in reverse order.
  - **`sort | uniq -c`**: standard pattern to count occurrences. `sort` groups identical lines, `uniq -c` counts them.

### **`systemctl`**
`systemctl` is a command to inspect and control the systemd system and service manager.
- **Usage**:
  - **`systemctl status docker`**: Checks if the Docker daemon is running.
  - **`systemctl start docker`**: Starts the service.