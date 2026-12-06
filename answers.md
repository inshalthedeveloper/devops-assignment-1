  DevOps Assignment 1


  Name:   Inshal Ahmed Khan
  Course:   Development and Operations
  SID: 65466



   Part 1: DevOps concepts (8 marks)

    Part 1, Question 1 (2 marks)

>   Question:   A company's developers finish a feature in two weeks, but operations deploys only once every three months and blames developers when a release breaks. Name two problems in this setup and explain how DevOps would fix each one.

  Answer:  

  Problem 1: Releases are slow and large.  
A feature is ready in two weeks but may wait up to three months to reach users. Many changes pile up into one big release, which is risky, and when it breaks it is hard to find the change that caused the failure.

  How DevOps fixes it:   The team releases small changes often and automates building, testing and deployment. Users get features sooner, and a failure in a small release is easier to find and undo.

  Problem 2: Development and operations are separated and blame each other.  
Developers are rewarded for change and operations for stability, so a "wall of confusion" forms between them. Blame hides the real cause and nobody improves the process.

  How DevOps fixes it:   Both sides work as one team that owns the code from idea to production. After a failure they hold a blameless review, find the cause in the process and fix it, using fast feedback from tests and monitoring.

    Part 1, Question 2 (2 marks)

>   Question:   List the eight stages of the DevOps lifecycle in order. Next to each stage, name one free tool from this course that is used there.

  Answer:  

  Order   Stage   Free tool   What happens in this stage  
 --- --- --- --- 
  1   Plan   GitHub Issues   Decide and record what needs to be done  
  2   Code   Git   Write the code and track its changes  
  3   Build   GitHub Actions   Build the application automatically  
  4   Test   pytest   Check that the code works correctly  
  5   Release   Docker   Package a version as a container image  
  6   Deploy   Kubernetes   Put the new version onto servers  
  7   Operate   Ansible   Configure and manage the running systems  
  8   Monitor   Prometheus   Collect metrics and detect problems  

The stages form an endless loop: what is learned from monitoring feeds the next plan.

    Part 1, Question 3 (2 marks)

>   Question:   For each of the five CALMS pillars, give one concrete action a student team in this course could take.

  Answer:  

  Pillar   Concrete action for a student team  
 --- --- 
    C  ulture   When something breaks, the whole team fixes it together and nobody is blamed.  
    A  utomation   Set up GitHub Actions to run the tests on every push.  
    L  ean   Use small branches and small pull requests, with one task in progress per person.  
    M  easurement   Record how long each pull request takes to be merged and how often a merge breaks the app.  
    S  haring   Write setup steps and lessons learned in the README for everyone.  

    Part 1, Question 4 (2 marks)

>   Question (a):   Name the four DORA metrics and say which two measure speed and which two measure stability.

  Answer:  

  DORA metric   Meaning   Measures  
 --- --- --- 
  Deployment frequency   How often the team releases to production   Speed  
  Lead time for changes   Time from a commit until it runs in production   Speed  
  Change failure rate   Share of releases that cause a failure   Stability  
  Time to restore service   How quickly the team recovers from a failure   Stability  

>   Question (b):   Match each practice to one of the Three Ways (Flow, Feedback, Continual learning).

  Answer:  

  Practice   Way   Reason  
 --- --- --- 
  An automated test that fails a push within minutes   Feedback   The developer quickly learns that something is wrong.  
  A blameless review after an outage   Continual learning   The team learns from failure and improves.  
  Releasing small changes every day instead of one big release every quarter   Flow   Work moves quickly in small batches to users.  

---

   Part 2: Linux command line (8 marks)

    Part 2, Task 1 (1 mark)

>   Question:   Create the directory structure `~/assignment/linux/data/reports` and `~/assignment/linux/data/archive` using `mkdir -p`. Show it with a command of your choice.

  Commands:  

```bash
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux
```

  Output:  

![alt text](image.png)

```

Explanation of each command:

  Command   What it does  
 --- --- 
  `mkdir -p ... reports ... archive`   `mkdir` makes directories. `-p` also creates any missing parent folders and gives no error if a folder already exists. `~` means my home folder.  
  `ls -R ~/assignment/linux`   `ls` lists contents. `-R` lists every subfolder as well, which proves the structure was created.  

    Part 2, Task 2 (2 marks)

>   Question:   Inside `~/assignment/linux`, create `report.txt` and `run.sh`. Set `report.txt` to `rw-r-----` and `run.sh` to `rwxr-xr--` using the numeric form of chmod. Show the result with `ls -l`. For each file, write the number you used and explain what the owner, group and others can do.

  Commands:  

```bash
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l
```

  Output:  

![alt text](image-1.png)
PASTE OUTPUT
```

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/assignment/linux`   Moves into the working folder.  
  `touch report.txt run.sh`   Creates the two empty files.  
  `chmod 640 report.txt`   Sets the permissions to `rw-r-----`.  
  `chmod 754 run.sh`   Sets the permissions to `rwxr-xr--`.  
  `ls -l`   Lists the files in long form, including permissions, owner and group.  

  How the numbers work:   read = 4, write = 2, execute = 1. The three digits are for owner, group and others, and each digit is the sum of the allowed permissions.

  File   Number   Owner   Group   Others  
 --- --- --- --- --- 
  `report.txt`   640   4+2 = 6: read and write   4: read only   0: no access  
  `run.sh`   754   4+2+1 = 7: read, write and execute   4+1 = 5: read and execute   4: read only  



    Part 2, Task 3 (2 marks)

>   Question:   Create a sample log file with this command, then answer the questions below using `grep`, a pipe and `wc -l` where needed:
>
> `printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log`
>
> - How many lines contain ERROR?
> - How many lines contain WARN?
> - Show only the lines that contain both ERROR and disk.

  Commands:  

```bash
cd ~/assignment/linux
printf 'INFO start\nERROR disk full\nINFO user login\nWARN slow response\nERROR timeout\nINFO user logout\nERROR disk full\nINFO backup done\nWARN memory high\nERROR timeout\nINFO restart\nERROR disk full\n' > server.log
grep ERROR server.log   wc -l
grep WARN server.log   wc -l
grep ERROR server.log   grep disk
```

  Output:  
![alt text](image-3.png)
```text
PASTE OUTPUT
```

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/assignment/linux`   Moves into the working folder.  
  `printf '...' > server.log`   Prints the text, turning each `\n` into a new line. `>` writes it into `server.log`, replacing any old content.  
  `grep ERROR server.log \  wc -l`   `grep` keeps lines containing ERROR. The pipe passes them to `wc -l`, which counts them.  
  `grep WARN server.log \  wc -l`   Counts the lines containing WARN.  
  `grep ERROR server.log \  grep disk`   The first `grep` keeps ERROR lines; the second keeps only those that also contain "disk".  

  Answers:  

- Lines containing ERROR:   5  
- Lines containing WARN:   2  
- Lines containing both ERROR and disk: `ERROR disk full`, appearing   3   times

    Part 2, Task 4 (2 marks)

>   Question:   Start a background process with `sleep 600 &`. Find its PID with `ps`, then stop it with a plain `kill`. Start a second one and stop it with `kill -9`. In two sentences, explain the difference between the two signals and when you would use each.

  Commands:  

```bash
sleep 600 &
ps aux   grep "[s]leep 600"
kill PID1
ps aux   grep "[s]leep 600"
sleep 600 &
ps aux   grep "[s]leep 600"
kill -9 PID2
ps aux   grep "[s]leep 600"
```

  Output:  

![alt text](image-4.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `sleep 600 &`   Starts a process that waits 600 seconds. `&` runs it in the background so the terminal stays free.  
  `ps aux \  grep "[s]leep 600"`   `ps aux` lists all processes and `grep` finds the sleep one. The `[s]` stops `grep` from matching its own line. The second column is the PID.  
  `kill PID1`   Sends SIGTERM to the first process, asking it to stop.  
  `ps aux \  grep "[s]leep 600"`   Confirms that the first process is gone.  
  `sleep 600 &`   Starts a second background process.  
  `ps aux \  grep "[s]leep 600"`   Finds the second PID.  
  `kill -9 PID2`   Sends SIGKILL, which forces the process to end.  
  `ps aux \  grep "[s]leep 600"`   Confirms that the second process is gone.  

  Difference between the signals:   A plain `kill` sends SIGTERM (15), which asks a process to stop and lets it save data and clean up, so it should be tried first. `kill -9` sends SIGKILL, which cannot be caught or ignored and ends the process without cleanup, so it is used only when a process does not respond to SIGTERM.


     Part 2, Task 5 (1 mark)

>   Question:   Run `whoami` and `groups`. Then run one command with `sudo` (for example `sudo apt update`). Explain why it is safer to use `sudo` for single commands than to stay logged in as root.

  Commands:  

```bash
whoami
groups
sudo apt update
```

  Output:  

![alt text](image-5.png)
![alt text](image-6.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `whoami`   Prints the user name I am logged in as.  
  `groups`   Lists the groups my user belongs to; the `sudo` group allows use of `sudo`.  
  `sudo apt update`   Runs one command as the superuser. `apt update` refreshes the list of available packages; it does not upgrade them.  

  Why `sudo` is safer:   Administrator power is used only for the command that needs it. A typing mistake in a normal session cannot damage system files, other programs do not run with full power, and each `sudo` command is logged with the user who ran it.

---

   Part 3: Git and GitHub (6 marks)

    Part 3, Task 1 (1 mark)

>   Question:   Create a folder `devops-assignment-1`, initialise a Git repository in it and set your name and email. Show them with `git config user.name` and `git config user.email`.

  Commands:  

```bash
mkdir ~/devops-assignment-1
cd ~/devops-assignment-1
git init -b main
git config user.name "Your Name"
git config user.email "you@example.com"
git config user.name
git config user.email
```

  Output:  

![alt text](image-7.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `mkdir ~/devops-assignment-1`   Creates the project folder.  
  `cd ~/devops-assignment-1`   Moves into it.  
  `git init -b main`   Creates a Git repository whose first branch is called `main`.  
  `git config user.name "Your Name"`   Sets the author name for this repository.  
  `git config user.email "you@example.com"`   Sets the author email for this repository.  
  `git config user.name`   Shows the saved name.  
  `git config user.email`   Shows the saved email.  

    Part 3, Task 2 (2 marks)

>   Question:   Create `README.md`, `answers.md` and a `.gitignore` that ignores `*.log`, `tmp/` and `.env`. Then create a file `server.log`, a folder `tmp/` with a file inside, and a `.env` file. Run `git status` to prove the ignored files do not appear, then stage and commit the rest with a meaningful message.

  Commands:  

```bash
echo "  DevOps Assignment 1" > README.md
touch answers.md
printf '*.log\ntmp/\n.env\n' > .gitignore
echo "test log" > server.log
mkdir tmp
echo "temporary" > tmp/file.txt
echo "SECRET=dummy" > .env
git status
git add README.md answers.md .gitignore
git commit -m "Add README, answers file and gitignore"
```

  Output:  

![alt text](image-8.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `echo "  DevOps Assignment 1" > README.md`   Creates the README with a title.  
  `touch answers.md`   Creates `answers.md` if it does not exist.  
  `printf '*.log\ntmp/\n.env\n' > .gitignore`   Writes three ignore rules, one per line: all log files, the `tmp` folder and `.env`.  
  `echo "test log" > server.log`   Creates a log file to test the first rule.  
  `mkdir tmp`   Creates the `tmp` folder.  
  `echo "temporary" > tmp/file.txt`   Puts a file inside it.  
  `echo "SECRET=dummy" > .env`   Creates a `.env` file with a dummy value.  
  `git status`   Shows which files are new or changed.  
  `git add README.md answers.md .gitignore`   Stages the three files for the next commit.  
  `git commit -m "..."`   Saves the staged files in the repository with a message.  

  Result:   `git status` lists only `.gitignore`, `README.md` and `answers.md`. The files `server.log`, `tmp/file.txt` and `.env` do not appear, which proves they are ignored.

    Part 3, Task 3 (1 mark)

>   Question:   Edit `README.md` and run `git status`, then `git add README.md`, then `git status` again, then `git commit`. Paste the output of each step and say which Git area (working directory, staging area or repository) holds the change at each step.

  Commands:  

```bash
echo "Practice assignment for Classes 1 to 3." >> README.md
git status
git add README.md
git status
git commit -m "Describe the assignment in README"
git status
```

  Output:  

![alt text](image-9.png)

  Explanation of each command:  

  Command   What it does   Where the change is  
 --- --- --- 
  `echo "..." >> README.md`   Adds a line to the end of the file (`>>` keeps the old text).   Working directory  
  `git status`   Shows "Changes not staged for commit".   Working directory  
  `git add README.md`   Moves the change to the staging area.   Staging area  
  `git status`   Shows "Changes to be committed".   Staging area  
  `git commit -m "..."`   Saves the change permanently in the history.   Local repository  
  `git status`   Confirms that this change is no longer pending.   Local repository  

    Part 3, Task 4 (2 marks)

>   Question:   Create an empty repository on GitHub (no README), add it as origin using the SSH URL, and push `main` with `git push -u origin main`. Paste the output of `git remote -v` and `git log --oneline` (at least four commits).

  Commands:  

```bash
git remote add origin git@github.com:YOUR-USER/devops-assignment-1.git
git push -u origin main
git remote -v
git log --oneline
```

  Output:  

![alt text](image-10.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `git remote add origin git@github.com:...`   Saves the GitHub repository's SSH address under the name `origin`.  
  `git push -u origin main`   Uploads `main` to GitHub. `-u` links the local branch to the remote one, so later `git push` is enough.  
  `git remote -v`   Shows the remote addresses used for fetch and push.  
  `git log --oneline`   Shows the history, one commit per line, newest first.  

---

   Part 4: Branching, merge conflicts and pull requests (10 marks)

    Part 4, Task 1 (2 marks)

>   Question:   Create a branch `add-notes` from `main`. Make two commits on it (add `notes.md`, then edit it). Switch back to `main`, merge the branch, delete it and paste the output of `git log --oneline --graph`. State whether the merge was a fast-forward and explain why.

  Commands:  

```bash
git switch -c add-notes
echo "My DevOps notes" > notes.md
git add notes.md
git commit -m "Add notes file"
echo "DevOps joins development and operations." >> notes.md
git add notes.md
git commit -m "Expand notes"
git switch main
git merge add-notes
git branch -d add-notes
git log --oneline --graph
```

  Output:  

![alt text](image-11.png)
![alt text](image-12.png)
  Explanation of each command:  

  Command   What it does  
 --- --- 
  `git switch -c add-notes`   Creates the branch and switches to it (`-c` means create).  
  `echo "My DevOps notes" > notes.md`   Creates the notes file.  
  `git add notes.md`   Stages the new file.  
  `git commit -m "Add notes file"`   First commit on the branch.  
  `echo "..." >> notes.md`   Edits the file by adding a line.  
  `git add notes.md`   Stages the edit.  
  `git commit -m "Expand notes"`   Second commit on the branch.  
  `git switch main`   Returns to `main`.  
  `git merge add-notes`   Brings the branch's commits into `main`.  
  `git branch -d add-notes`   Deletes the merged branch.  
  `git log --oneline --graph`   Shows the history as a graph.  

  Was it a fast-forward?   Yes. `main` had no new commits after `add-notes` was created, so Git only moved the `main` pointer forward to the branch's latest commit. No merge commit was needed.

    Part 4, Task 2 (3 marks)

>   Question:   Create a file `greeting.txt` containing one line, `Hello from main`, and commit it. Create `branch-a` that changes the line to `Hello from A` and `branch-b` that changes it to `Hello from B`, each with a commit. Merge both into `main` so that Git reports a conflict. Paste the file with the conflict markers, then resolve it by keeping both greetings, and commit. Explain what `<<<<<<<`, `=======` and `>>>>>>>` mean and why Git could not resolve this by itself.

  Step 1: Create the conflict  

  Commands:  

```bash
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting file"
git switch -c branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Greeting from branch A"
git switch main
git switch -c branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Greeting from branch B"
git switch main
git merge branch-a
git merge branch-b
cat greeting.txt
```

  Output (including the file with conflict markers):  

![alt text](image-13.png)
![alt text](image-14.png)
  Explanation of each command:  

  Command   What it does  
 --- --- 
  `echo "Hello from main" > greeting.txt`   Creates the file with one line.  
  `git add` and `git commit`   Save the starting version on `main`.  
  `git switch -c branch-a`   Creates `branch-a` from `main` and switches to it.  
  `echo "Hello from A" > greeting.txt`   Replaces the line on this branch.  
  `git add` and `git commit`   Save branch A's version.  
  `git switch main`   Returns to `main`, so the next branch starts from the same point.  
  `git switch -c branch-b`   Creates `branch-b` and switches to it.  
  `echo "Hello from B" > greeting.txt`   Replaces the same line differently.  
  `git add` and `git commit`   Save branch B's version.  
  `git switch main`   Returns to `main` for merging.  
  `git merge branch-a`   Succeeds as a fast-forward.  
  `git merge branch-b`   Reports a conflict in `greeting.txt`.  
  `cat greeting.txt`   Displays the file with the conflict markers.  

  Step 2: Resolve the conflict by keeping both greetings  

  Commands:  

```bash
printf 'Hello from A\nHello from B\n' > greeting.txt
cat greeting.txt
git add greeting.txt
git commit -m "Resolve conflict: keep both greetings"
git log --oneline --graph
```

  Output:  

![alt text](image-15.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `printf '...' > greeting.txt`   Rewrites the file with both greetings and no markers.  
  `cat greeting.txt`   Checks the resolved content.  
  `git add greeting.txt`   Tells Git the conflict is resolved.  
  `git commit -m "..."`   Completes the merge with a merge commit that has two parents.  
  `git log --oneline --graph`   Shows both branches joining in the history.  

  Meaning of the conflict markers:  

  Marker   Meaning  
 --- --- 
  `<<<<<<< HEAD`   Start of the version on the current branch (`main`, which now contains A).  
  `=======`   Divider between the two versions.  
  `>>>>>>> branch-b`   End of the version coming from the branch being merged.  

  Why Git could not resolve it:   Both branches changed the same line in different ways. Git cannot know which text is correct, so it stops and asks a person to decide.

    Part 4, Task 3 (4 marks, with a partner)

>   Question:   Fork your partner's `devops-assignment-1` and clone your fork. Create a branch `add-yourname-tip`, add a file `tips/yourname.md` with three lines of DevOps advice, commit, and push the branch. Open a pull request to your partner's repository with a clear title and description (2 marks). Review your partner's pull request: leave at least two comments, one on a specific line, then approve or request changes, and merge it if approved (2 marks). Submit the links to both pull requests.

  Step on GitHub:   Open the partner's repository and click   Fork  . Because I already have a repository with the same name, I name the fork `partner-devops-assignment-1`.

  Commands:  

```bash
cd ~
git clone git@github.com:YOUR-USER/partner-devops-assignment-1.git
cd partner-devops-assignment-1
git switch -c add-yourname-tip
mkdir -p tips
printf 'Make small commits often.\nAutomate tests so problems are found early.\nNever commit passwords or keys.\n' > tips/yourname.md
git add tips/yourname.md
git commit -m "Add DevOps tips from yourname"
git push -u origin add-yourname-tip
```

  Output:  

![alt text](image-4-1.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~`   Goes to the home folder, outside my own repository.  
  `git clone git@github.com:...`   Downloads my fork to my computer.  
  `cd partner-devops-assignment-1`   Moves into the cloned folder.  
  `git switch -c add-yourname-tip`   Creates and switches to the new branch.  
  `mkdir -p tips`   Creates the `tips` folder.  
  `printf '...' > tips/yourname.md`   Writes three lines of advice into the file.  
  `git add tips/yourname.md`   Stages the file.  
  `git commit -m "..."`   Commits it.  
  `git push -u origin add-yourname-tip`   Uploads the branch to my fork.  

  Pull request details:  

-   Title:   Add DevOps tips from yourname
-   Description:   Adds `tips/yourname.md` with three short pieces of DevOps advice about small commits, automated testing and keeping secrets out of Git. No existing files are changed.
-   Base:   partner's repository, `main` branch

  Reviewing my partner's pull request:  

1. Open the pull request in my repository and click   Files changed  .
2. Click   +   beside a line, write a comment and click   Start a review  .
3. Add a second comment.
4. Submit the review with   Approve   or   Request changes  .
5. If approved, click   Merge pull request   and delete the branch.

  Links:  

- My pull request to my partner: PASTE LINK
- My partner's pull request to my repository: PASTE LINK

    Part 4, Task 4 (1 mark)

>   Question:   In your own repository, create a GitHub Issue titled "Add Part 6 notes" with the label documentation. Close it by pushing a commit to `main` whose message contains `Closes  1` (use your issue's number). Paste a link to the closed issue.

  Step on GitHub:     Issues   →   New issue   → title `Add Part 6 notes` → label `documentation` → create it, and note its number.

  Commands:  

```bash
cd ~/devops-assignment-1
git switch main
git pull origin main
echo "Part 6 notes: Bash scripts and cron." >> notes.md
git add notes.md
git commit -m "Add Part 6 notes, Closes  ISSUE-NUMBER"
git push
```

  Output:  

c:\Users\POS\Desktop\devops\image-4.png

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/devops-assignment-1`   Returns to my own repository.  
  `git switch main`   Makes sure I am on `main`.  
  `git pull origin main`   Downloads the partner's merged pull request so my copy is up to date.  
  `echo "..." >> notes.md`   Adds the Part 6 note.  
  `git add notes.md`   Stages the change.  
  `git commit -m "... Closes  ISSUE-NUMBER"`   Commits with the keyword that closes the issue.  
  `git push`   Uploads to `main`; GitHub then closes the issue automatically.  

  Closed issue link:   [PASTE LINK](https://github.com/inshalthedeveloper/devops-assignment-1/issues/1)

---

   Part 5: Services, environment variables and SSH (8 marks)

    Part 5, Task 1 (3 marks)

>   Question:   Install the apache2 web server. Check its status, stop it and prove it is stopped, start it again, make it start automatically at boot and prove that with `systemctl is-enabled apache2`. Then show only today's log entries for the service with `journalctl`. Explain in two sentences the difference between `systemctl start` and `systemctl enable`.

  Commands:  

```bash
sudo apt update
sudo apt install -y apache2
systemctl status apache2 --no-pager
sudo systemctl stop apache2
systemctl is-active apache2
curl -I http://localhost
sudo systemctl start apache2
sudo systemctl enable apache2
systemctl is-enabled apache2
systemctl status apache2 --no-pager
journalctl -u apache2 --since today --no-pager
```

  Output:  

![alt text](image-16.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `sudo apt update`   Refreshes the package list.  
  `sudo apt install -y apache2`   Installs Apache; `-y` answers yes automatically.  
  `systemctl status apache2 --no-pager`   Shows whether the service is running; `--no-pager` prints without opening a viewer.  
  `sudo systemctl stop apache2`   Stops the service.  
  `systemctl is-active apache2`   Prints `inactive`, proving it is stopped.  
  `curl -I http://localhost`   Requests only the response headers; it fails because the server is stopped.  
  `sudo systemctl start apache2`   Starts the service again.  
  `sudo systemctl enable apache2`   Makes it start at every boot.  
  `systemctl is-enabled apache2`   Prints `enabled` as proof.  
  `systemctl status apache2 --no-pager`   Confirms it is running again.  
  `journalctl -u apache2 --since today --no-pager`   Shows today's log entries for this service only (`-u` means unit).  

  Difference between start and enable:   `systemctl start` runs the service now but does not by itself make it start after a reboot. `systemctl enable` makes the service start automatically at every boot but does not by itself start it now.

  Screenshot:  

![Part 5 Task 1](screenshots/p5t1.png)

    Part 5, Task 2 (1 mark)

>   Question:   Run `export APP_ENV=staging`, then show it with `echo $APP_ENV` and `printenv APP_ENV`. Open a new terminal and check whether the variable exists there. Explain what you saw, and name the file you would edit to make a variable permanent.

  Commands (first terminal):  

```bash
export APP_ENV=staging
echo $APP_ENV
printenv APP_ENV
```

  Output:  

![alt text](image-17.png)
  Commands (new terminal):  

```bash
echo $APP_ENV
printenv APP_ENV
```

  Output:  

![alt text](image-18.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `export APP_ENV=staging`   Creates an environment variable that programs started from this shell can read.  
  `echo $APP_ENV`   Prints the variable's value; `$` reads the variable.  
  `printenv APP_ENV`   Prints it from the environment; it prints nothing if the variable is not set.  

  What I saw:   The first terminal showed `staging`, but the new terminal showed an empty line for `echo` and nothing for `printenv`. This is because `export` lasts only for that shell session.

  Making it permanent:   Add `export APP_ENV=staging` to the file `~/.bashrc`, then run `source ~/.bashrc` or open a new terminal.



    Part 5, Task 3 (4 marks, with a partner)

>   Question:   Set up password-less SSH between your two machines:
> - Find your partner's IP address with `hostname -I` on their machine, and generate a key pair on yours with `ssh-keygen` (1 mark).
> - Install your public key on their machine with `ssh-copy-id`, then log in with `ssh` without typing a password (1 mark).
> - Copy a file named `hello-from-yourname.txt` to their home directory with `scp`, and show their `~/.ssh/authorized_keys` containing your public key (1 mark).
> - Explain which key must stay private and what could happen if it is shared (1 mark).
>
> If you cannot reach a partner's machine, use a second VM, or `ssh localhost`, and say so in your answer.

  Commands (on the partner's machine):  

```bash
sudo apt install -y openssh-server
sudo systemctl enable --now ssh
whoami
hostname -I
```

  Output:  

![alt text](image-20.png)
![alt text](image-21.png)
![WHO AM I ](image-22.png)

  Commands (on my machine):  

```bash
ls ~/.ssh/id_ed25519.pub
ssh-keygen -t ed25519 -C "you@example.com"
ssh-copy-id PARTNER-USER@PARTNER-IP
ssh PARTNER-USER@PARTNER-IP "whoami; hostname"
echo "Hello from yourname" > hello-from-yourname.txt
scp hello-from-yourname.txt PARTNER-USER@PARTNER-IP:~/
ssh PARTNER-USER@PARTNER-IP "ls -l ~/hello-from-yourname.txt; cat ~/.ssh/authorized_keys"
```

  Output:  

![alt text](image-19.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `sudo apt install -y openssh-server`   Installs the SSH server so the machine accepts connections.  
  `sudo systemctl enable --now ssh`   Starts SSH now and at every boot.  
  `whoami`   Shows the partner's user name.  
  `hostname -I`   Shows the machine's IP address.  
  `ls ~/.ssh/id_ed25519.pub`   Checks whether a key already exists. If it does, I reuse it and skip `ssh-keygen`.  
  `ssh-keygen -t ed25519 -C "..."`   Creates a key pair of type ed25519; `-C` adds a label. An empty passphrase allows login with no prompt.  
  `ssh-copy-id PARTNER-USER@PARTNER-IP`   Adds my public key to the partner's `authorized_keys`; asks for their password this one time.  
  `ssh ... "whoami; hostname"`   Logs in without a password and runs two commands there.  
  `echo "..." > hello-from-yourname.txt`   Creates the file to send.  
  `scp ... :~/`   Securely copies the file to the partner's home folder.  
  `ssh ... "ls -l ...; cat ~/.ssh/authorized_keys"`   Proves the file arrived and shows my public key in their file.  

  Which key must stay private:   The private key, `~/.ssh/id_ed25519`, must never be shared; only the public key, `id_ed25519.pub`, is given to others. Anyone who obtains the private key (and its passphrase, if it has one) can log in as me on every machine that trusts it and read, change or delete data. If it leaks, I must remove its public key from those machines and generate a new pair.

  

   Part 6: Bash scripting and cron (10 marks)

>   Instruction:   Put all scripts in a `scripts/` folder in your repository. Each script must start with ` !/bin/bash`, be executable, and be committed to Git. For each script, paste the output of one successful run.

    Part 6, Task 1 (2 marks)

>   Question:   `sys_report.sh`: store the hostname and today's date (format YYYY-MM-DD) in variables using command substitution, then print the hostname, the date, the current user and the disk usage of `/` (use `df -h /`).

  Script `scripts/sys_report.sh`:  

```bash
 !/bin/bash
HOST_NAME=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOST_NAME"
echo "Date: $TODAY"
echo "Current user: $(whoami)"
echo "Disk usage of /:"
df -h /
```

  Explanation of the script:  

  Line   What it does  
 --- --- 
  ` !/bin/bash`   Tells Linux to run the file with Bash.  
  `HOST_NAME=$(hostname)`   Runs `hostname` and stores the result (command substitution).  
  `TODAY=$(date +%Y-%m-%d)`   Stores today's date as YYYY-MM-DD.  
  `echo "Hostname: $HOST_NAME"`   Prints the host name.  
  `echo "Date: $TODAY"`   Prints the date.  
  `echo "Current user: $(whoami)"`   Prints the current user.  
  `echo "Disk usage of /:"`   Prints a heading.  
  `df -h /`   Shows disk usage of `/` in readable units.  

  Commands:  

```bash
cd ~/devops-assignment-1
chmod +x scripts/sys_report.sh
./scripts/sys_report.sh
git add scripts/sys_report.sh
git commit -m "Add system report script"
```

![alt text](image-23.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/devops-assignment-1`   Moves into the repository.  
  `chmod +x scripts/sys_report.sh`   Makes the script executable.  
  `./scripts/sys_report.sh`   Runs the script.  
  `git add ...`   Stages the script.  
  `git commit -m "..."`   Commits it.  

    Part 6, Task 2 (3 marks)

>   Question:   `backup_linux.sh`: archive your `~/assignment/linux` folder (from Part 2) into `~/assignment/backups/linux-<timestamp>.tar.gz`, where the timestamp has the format YYYY-MM-DD-HHMM. The script must create the backup folder if it is missing, and must print an error and exit with code 1 if the source folder does not exist. Prove both cases: run it normally, then rename the source folder, run it again, and show `echo $?`. Check the archive contents with `tar -tzf`.

  Script `scripts/backup_linux.sh`:  

```bash
 !/bin/bash
SOURCE="$HOME/assignment/linux"
DEST="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$DEST/linux-$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE" ]; then
    echo "Error: source folder $SOURCE does not exist"
    exit 1
fi

mkdir -p "$DEST"

if tar -czf "$ARCHIVE" -C "$HOME/assignment" linux; then
    echo "Backup saved: $ARCHIVE"
else
    echo "Error: backup failed"
    exit 1
fi
```

  Explanation of the script:  

  Line   What it does  
 --- --- 
  ` !/bin/bash`   Runs the file with Bash.  
  `SOURCE=...`   The folder to back up.  
  `DEST=...`   The folder where backups are stored.  
  `TIMESTAMP=$(date +%Y-%m-%d-%H%M)`   Current date and time as YYYY-MM-DD-HHMM.  
  `ARCHIVE=...`   Full name of the backup file.  
  `if [ ! -d "$SOURCE" ]; then`   Checks whether the source folder is missing (`-d` tests for a directory, `!` means not).  
  `echo "Error: ..."` and `exit 1`   Prints an error and ends with a failure code.  
  `fi`   Ends the `if` block.  
  `mkdir -p "$DEST"`   Creates the backup folder if needed.  
  `if tar -czf ... -C ... linux; then`   Creates a compressed archive (`c` create, `z` gzip, `f` file name). `-C` changes folder first, so paths start at `linux/`.  
  `echo "Backup saved: ..."`   Success message.  
  `else`, `echo`, `exit 1`   Reports a failure if `tar` did not succeed.  

  Commands:  

```bash
cd ~/devops-assignment-1
chmod +x scripts/backup_linux.sh
./scripts/backup_linux.sh
echo $?
tar -tzf "$(ls -t ~/assignment/backups/*.tar.gz   head -1)"
mv ~/assignment/linux ~/assignment/linux_renamed
./scripts/backup_linux.sh
echo $?
mv ~/assignment/linux_renamed ~/assignment/linux
git add scripts/backup_linux.sh
git commit -m "Add backup script"
```

  Output:  

![alt text](image-24.png)
![alt text](image-25.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/devops-assignment-1`   Moves into the repository.  
  `chmod +x scripts/backup_linux.sh`   Makes the script executable.  
  `./scripts/backup_linux.sh`   Normal run: creates a backup.  
  `echo $?`   Shows the exit code of the last command; `0` means success.  
  `tar -tzf "$(ls -t ... \  head -1)"`   Lists the contents of the newest archive without extracting it (`t` means list).  
  `mv ~/assignment/linux ~/assignment/linux_renamed`   Renames the source folder to test the error case.  
  `./scripts/backup_linux.sh`   Runs again and prints the error.  
  `echo $?`   Shows exit code `1`.  
  `mv ~/assignment/linux_renamed ~/assignment/linux`   Restores the original name.  
  `git add` and `git commit`   Save the script in Git.  

    Part 6, Task 3 (3 marks)

>   Question:   `site_check.sh`: use `curl` to fetch the HTTP status code of `http://localhost` without printing the page. Print OK if the code is 200; otherwise print FAIL with the code and exit with code 1. Test it with apache2 running, then with apache2 stopped, and show the exit code each time.

  Script `scripts/site_check.sh`:  

```bash
 !/bin/bash
URL="http://localhost"
CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$CODE" = "200" ]; then
    echo "OK"
else
    echo "FAIL $CODE"
    exit 1
fi
```

  Explanation of the script:  

  Line   What it does  
 --- --- 
  ` !/bin/bash`   Runs the file with Bash.  
  `URL="http://localhost"`   The address to check.  
  `CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")`   `-s` is silent, `-o /dev/null` throws away the page, `-w` prints only the status code, which is stored in `CODE`.  
  `if [ "$CODE" = "200" ]; then`   Checks whether the request succeeded.  
  `echo "OK"`   Printed when the code is 200.  
  `else`, `echo "FAIL $CODE"`, `exit 1`   Prints the failing code and exits with 1.  
  `fi`   Ends the `if` block.  

  Commands:  

```bash
cd ~/devops-assignment-1
chmod +x scripts/site_check.sh
sudo systemctl start apache2
./scripts/site_check.sh
echo $?
sudo systemctl stop apache2
./scripts/site_check.sh
echo $?
sudo systemctl start apache2
git add scripts/site_check.sh
git commit -m "Add site check script"
```

  Output:  

![alt text](image-26.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `cd ~/devops-assignment-1`   Moves into the repository.  
  `chmod +x scripts/site_check.sh`   Makes the script executable.  
  `sudo systemctl start apache2`   Ensures the web server is running.  
  `./scripts/site_check.sh`   Prints `OK`.  
  `echo $?`   Shows exit code `0`.  
  `sudo systemctl stop apache2`   Stops the web server.  
  `./scripts/site_check.sh`   Prints `FAIL 000`, because there is no response.  
  `echo $?`   Shows exit code `1`.  
  `sudo systemctl start apache2`   Starts the server again.  
  `git add` and `git commit`   Save the script in Git.  

    Part 6, Task 4 (2 marks)

>   Question:   Schedule `site_check.sh` with `crontab -e` to run every 2 minutes, appending all output, including errors, to `~/assignment/cron.log`. Use absolute paths. Wait long enough for at least two runs, then paste `crontab -l` and the last lines of the log. Finally, write (do not install) crontab time fields for: (a) every day at 14:30; (b) every Monday to Friday at 06:00.

  Line added with `crontab -e`:  

```text
*/2 * * * * /home/YOUR-USER/devops-assignment-1/scripts/site_check.sh >> /home/YOUR-USER/assignment/cron.log 2>&1
```

  Explanation of the line:  

  Part   Meaning  
 --- --- 
  `*/2`   Minute: every 2 minutes.  
  `* * * *`   Every hour, day of month, month and day of week.  
  `/home/.../site_check.sh`   Absolute path of the script.  
  `>> /home/.../cron.log`   Appends the output to the log.  
  `2>&1`   Sends error messages to the same place.  

  Commands (run the last two after at least five minutes):  

```bash
crontab -e
crontab -l
tail -n 5 /home/YOUR-USER/assignment/cron.log
```

  Output:  

![alt text](image-27.png)

  Explanation of each command:  

  Command   What it does  
 --- --- 
  `crontab -e`   Opens my cron table for editing.  
  `crontab -l`   Lists the installed cron jobs.  
  `tail -n 5 .../cron.log`   Shows the last five lines of the log.  

  Time fields (written only, not installed):  

  Schedule   Minute   Hour   Day of month   Month   Day of week   Fields  
 --- --- --- --- --- --- --- 
  (a) Every day at 14:30   30   14   *   *   *   `30 14 * * *`  
  (b) Monday to Friday at 06:00   0   6   *   *   1-5   `0 6 * * 1-5`  
