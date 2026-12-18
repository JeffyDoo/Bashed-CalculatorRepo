# Calculator (It's no longer simple)

Bash Calculator is a custom command-line calculator built entirely in bash for the [Hack Club](https://hackclub.com) program [Bashed](https://bashed.hackclub.com).

### Features
Bash Calculator evaluates full scientific math expressions via `bc -l`, persists custom variables across sessions in `vars-for-calculator.txt`, and records every calculation to a timestamped log in `receipt-for-calculator.txt`.

---

### Installation and Setup
Before running Bash Calculator, clone the repository and make `calculator.sh` executable:

1. `git clone https://github.com/JeffyDoo/Bashed-CalculatorRepo.git`
2. `cd Bashed-CalculatorRepo`
3. `chmod +x calculator.sh`

To launch the calculator, run this command:

`./calculator.sh`

---

### Requirements
You must have `bash` and `bc` installed on your system. `mlocate` or `plocate` (`locate`) is optional—if unavailable, the calculator automatically falls back to `find`.

---

### Notice
- Variable names are automatically converted to lowercase (`${var,,}`) to match `bc` syntax, and updating an existing variable overwrites its previous value.
- Both `receipt-for-calculator.txt` and `vars-for-calculator.txt` are created in your home directory (`~`) by default if not found elsewhere.
- For the fastest file discovery, keep both `receipt-for-calculator.txt` and `vars-for-calculator.txt` in `~` or run `sudo updatedb` after moving them.

---

| Calculator Input | Description |
| --- | --- |
| `12 * (4 + 3)` | Evaluates standard arithmetic and scientific math expressions (`bc -l`) with two-decimal precision (`scale=2`) |
| `x is 42` | Saves a persistent custom variable (`x`) to `vars-for-calculator.txt` across sessions |
| `x / 2` | Loads all saved variables from `vars-for-calculator.txt` and evaluates the expression |
| `clear` | Prompts for confirmation (`y`/`n`) and wipes all saved variables from `vars-for-calculator.txt` |
| `y` / `yes` | Continues the interactive session to solve another problem |
| `n` / `no` | Cleanly exits the calculator |
