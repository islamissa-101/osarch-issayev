# Lab 8 — Bandit 0–12, and your first bash script
Pair: Issayev
Date: 2026-12-05

## What I did
| Level | Command | Reasoning |
| :--- | :--- | :--- |
| 0 | `ssh bandit0@bandit.labs.overthewire.org -p 2220` | The server listens on custom SSH port 2220, specified via -p. |
| 1 | `cat readme` | The password for the next level is in the plain text file readme in the home directory. |
| 2 | `cat ./-` | The dash filename is treated as stdin by cat; relative path ./- forces treating it as a file. |
| 3 | `cat "spaces in this filename"` | Enclosing filename in double quotes avoids shell word splitting on spaces. |
| 4 | `file inhere/*` | Used the file command to check file MIME types and identify the only ASCII text file. |
| 5 | `find inhere -type f -size 1033c ! -executable` | Filtered files by exact byte size (1033c), regular file type, and non-executable permissions. |
| 6 | `find / -user bandit7 -group bandit6 -size 33c 2>/dev/null` | Searched root filesystem by user, group, and size; redirected stderr to discard permission denied errors. |
| 7 | `grep "millionth" data.txt` | Used grep to filter and extract the line containing the keyword millionth. |
| 8 | `sort data.txt | uniq -u` | Sorted the file so uniq could filter duplicate lines and isolate the unique line. |
| 9 | `strings data.txt | grep "==="` | Extracted printable strings from the binary file and filtered for lines starting with '=' signs. |
| 10 | `base64 -d data.txt` | Decoded base64-encoded text data back to plaintext. |
| 11 | `tr 'A-Za-z' 'N-ZA-Mn-za-m' < data.txt` | Applied ROT13 decryption by rotating character ranges by 13 positions using tr. |
| 12 | `xxd -r data.txt ...` | Reconstructed binary file from hexdump in a temp directory, identified layers using file, and extracted with gzip, bzip2, and tar. |

## Result
Developed scripts/bandit.sh to automate level connections, validated against bad arguments and non-numeric inputs, and verified with ShellCheck.

## What did not work the first time
The initial git checkout failed due to NTFS path restrictions in Windows with angular brackets; resolved by configuring sparse-checkout to exclude the problematic path.

## Evidence
- [evidence/script-run-no-argument.txt](evidence/script-run-no-argument.txt) — proves script rejects missing arguments with stderr error and exit code 1.
- [evidence/script-run-level-5.txt](evidence/script-run-level-5.txt) — recorded session showing connection and basic commands on Bandit level 5.
- [evidence/shellcheck-clean.txt](evidence/shellcheck-clean.txt) — ShellCheck report verifying clean syntax and exit code 0.
