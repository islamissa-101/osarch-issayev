# Lab 7 — CLI dojo

Shell: `cmd.exe` on the Windows guest. No graphical tool was used to solve any challenge (Notepad in #8 was only started and killed from the shell, as the challenge asks).
Solved: **16 of 20** (#1–#16).
Evidence: `evidence/output-all-challenges.txt` (a header, the command's output and its errors for every challenge) and `evidence/screenshots/chNN.png`.

| # | Challenge | Command | Time |
|---|---|---|---|
| 1 | Print the full path of the current directory | `cd` | 02:11 |
| 2 | Computer name and logged-in account | `hostname & whoami` | 02:15 |
| 3 | Create `C:\dojo\logs\old` and `C:\dojo\backup` with one command | `mkdir C:\dojo\logs\old C:\dojo\backup` | 02:18 |
| 4 | `notes.txt` with "dojo started" and the current time, one line | `(echo dojo started& echo %time%) > C:\dojo\notes.txt` | 02:18 |
| 5 | Full path of the `ping` that runs | `where ping` | 02:19 |
| 6 | IPv4, default gateway and DNS servers only | `ipconfig /all \| findstr /c:"IPv4 Address" /c:"Default Gateway" /c:"DNS Servers"` | 02:21 |
| 7 | Save running processes to `procs.txt`, count its lines | `tasklist > C:\dojo\procs.txt & type C:\dojo\procs.txt \| find /c /v ""` | 02:23 |
| 8 | Start Notepad, find its PID, end it by PID | `start notepad` · `tasklist /fi "imagename eq notepad.exe"` · `taskkill /pid 5332 /pid 4796 /f` | 02:25 |
| 9 | Only the ERROR lines of app.log | `findstr "ERROR" C:\dojo\logs\app.log` | 02:26 |
| 10 | Number of non-INFO lines | `findstr /v "INFO" C:\dojo\logs\app.log \| find /c /v ""` | 02:26 |
| 11 | Copy app.log to backup, show both sizes with one `dir` | `copy /y C:\dojo\logs\app.log C:\dojo\backup & dir C:\dojo\logs\app.log C:\dojo\backup\app.log` | 02:27 |
| 12 | `dir C:\nothing-here` silent, error into errors.txt | `dir C:\nothing-here > nul 2> C:\dojo\errors.txt` | 02:28 |
| 13 | Ping gateway once, print only "gateway OK"/"gateway DOWN" | `ping -n 1 192.168.34.2 \| find "TTL=" > nul && echo gateway OK \|\| echo gateway DOWN` | 02:28 |
| 14 | Lines mentioning user1, case-insensitive, numbered | `findstr /n /i "user1" C:\dojo\logs\app.log` | 02:29 |
| 15 | scores.txt from highest to lowest | `sort /r C:\dojo\scores.txt` | 02:30 |
| 16 | Processes using more than 50 MB | `tasklist /fi "memusage gt 51200"` | 02:31 |
| 17 | Process listening on TCP 135, by name | — not solved — | — |
| 18 | `dojo.test` → 127.0.0.1, prove, undo, prove | — not solved — | — |
| 19 | Every file under C:\dojo with path and size in bytes | — not solved — | — |
| 20 | robocopy mirror with log, four runs, exit codes | — not solved — | — |

## Notes on the harder ones

**#7.** `find /c /v ""` counts lines that do *not* contain the empty string, which is all of them.

**#8.** Windows 11 Notepad runs as two `Notepad.exe` processes (PIDs 5332 and 4796). `taskkill` accepts several `/pid` switches, so both were ended by PID in one command. A second `tasklist` shows "No tasks are running".

**#10.** `findstr /v` keeps the lines that do not match. 7 ERROR + 4 WARN = **11**.

**#12.** `dir` writes its normal output to stream 1 (sent to `nul`) and the error "File Not Found" to stream 2 (sent to the file).

**#13.** `ping` returns exit code 0 even when the reply is "Destination host unreachable", so the test looks for `TTL=`, which is only in a real reply. `&&` runs if `find` succeeded, `||` if it failed. The gateway, 192.168.34.2, comes from `ipconfig /all` (#6).

**#14.** There are **13** lines, not one. `findstr` matches substrings, so "user1" is also inside user10 … user19 (10 more INFO lines). On top of that, user1 itself appears in an INFO, an ERROR and a WARN line. An exact match needs the end-of-word anchor: `findstr /n /i /r "user1\>"` gives 3 lines.

**#15.** `sort` compares text, not numbers. It is correct here only because every score has two digits.

**#16.** `memusage` is in KB: 50 MB = 50 × 1024 = 51200 KB.
