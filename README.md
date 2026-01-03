# Local Development Setup Guide

This guide will walk you through setting up the complete development environment on your local machine using VS Code Dev Containers. No prior experience required!

---

## Table of Contents
1. [Prerequisites Installation](#1-prerequisites-installation)
2. [GitHub Account Setup](#2-github-account-setup)
3. [SSH Key Generation](#3-ssh-key-generation)
4. [Fork & Clone Repository](#4-fork--clone-repository)
5. [Configure Dev Container](#5-configure-dev-container)
6. [First-Time Container Setup](#6-first-time-container-setup)
7. [Verify Installation](#7-verify-installation)
8. [Daily Development Workflow](#8-daily-development-workflow)
9. [Common Issues & Solutions](#9-common-issues--solutions)

---

## 1. Prerequisites Installation

### Windows Users

#### Step 1.1: Install Rancher Desktop
1. Download Rancher Desktop from [https://rancherdesktop.io/](https://rancherdesktop.io/)
2. Run the installer (`.exe` file) and follow the setup wizard
3. **Important:** During installation, when asked to choose container runtime:
   - Select **"dockerd (moby)"** as the container engine
   - This ensures compatibility with VS Code Dev Containers
4. After installation, launch Rancher Desktop
5. Wait for initialization to complete (status shows "Running" in system tray)
6. **Configure Supporting Utilities:**
   - Click Rancher Desktop icon in system tray → **Preferences**
   - Go to **"Supporting Utilities"**
   - Ensure **docker CLI** is installed (check the box)
   - Click **Apply** if you made changes

#### Step 1.2: Install Visual Studio Code
1. Download VS Code from [https://code.visualstudio.com/](https://code.visualstudio.com/)
2. Run the installer with default settings
3. Launch VS Code after installation

#### Step 1.3: Install Dev Containers Extension
1. Open VS Code
2. Click the Extensions icon in the left sidebar (or press `Ctrl+Shift+X`)
3. Search for "Dev Containers"
4. Click **Install** on "Dev Containers" by Microsoft
5. Restart VS Code if prompted

#### Step 1.4: Install Git for Windows
1. Download Git from [https://git-scm.com/download/win](https://git-scm.com/download/win)
2. Run the installer
3. **Important:** During installation, select "Git from the command line and also from 3rd-party software"
4. Keep all other settings as default
5. Complete installation

---

### macOS Users

#### Step 1.1: Install Rancher Desktop
1. Download Rancher Desktop from [https://rancherdesktop.io/](https://rancherdesktop.io/)
2. Open the `.dmg` file and drag Rancher Desktop to Applications
3. Launch Rancher Desktop from Applications folder
4. **Important:** When prompted to choose container runtime:
   - Select **"dockerd (moby)"** as the container engine
   - This ensures compatibility with VS Code Dev Containers
5. Grant necessary permissions when prompted
6. Wait for Rancher Desktop to start (icon in menu bar shows "Running")
7. **Configure Supporting Utilities:**
   - Click Rancher Desktop in menu bar → **Preferences**
   - Go to **"Supporting Utilities"**
   - Ensure **docker CLI** is installed
   - Click **Apply** if you made changes

**Alternative Installation via Homebrew:**
```bash
brew install --cask rancher
```

#### Step 1.2: Install Visual Studio Code
1. Download VS Code from [https://code.visualstudio.com/](https://code.visualstudio.com/)
2. Open the `.zip` file and drag VS Code to Applications
3. Launch VS Code from Applications

#### Step 1.3: Install Dev Containers Extension
1. Open VS Code
2. Click the Extensions icon in the left sidebar (or press `Cmd+Shift+X`)
3. Search for "Dev Containers"
4. Click **Install** on "Dev Containers" by Microsoft
5. Restart VS Code if prompted

#### Step 1.4: Install Git (if not already installed)
1. Open Terminal
2. Run: `git --version`
3. If not installed, macOS will prompt you to install Command Line Developer Tools
4. Click **Install** and follow the prompts

---

### Linux Users

#### Step 1.1: Install Rancher Desktop
1. Download the appropriate package from [https://rancherdesktop.io/](https://rancherdesktop.io/)
   - For Ubuntu/Debian: Download `.deb` file
   - For Fedora/RHEL: Download `.rpm` file
   - For Arch: Use AUR package

**Ubuntu/Debian:**
```bash
# Download the .deb file from rancherdesktop.io
# Then install it
sudo apt install ./rancher-desktop-<version>.deb
```

**Or using AppImage:**
```bash
# Download AppImage from rancherdesktop.io
chmod +x Rancher.Desktop-<version>.AppImage
./Rancher.Desktop-<version>.AppImage
```

2. Launch Rancher Desktop
3. **Important:** When asked to choose container runtime:
   - Select **"dockerd (moby)"**
4. Configure Supporting Utilities:
   - Go to Preferences → Supporting Utilities
   - Ensure **docker CLI** is installed

#### Step 1.2: Install Visual Studio Code
```bash
# Download and install VS Code
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor > packages.microsoft.gpg
sudo install -o root -g root -m 644 packages.microsoft.gpg /etc/apt/trusted.gpg.d/
sudo sh -c 'echo "deb [arch=amd64] https://packages.microsoft.com/repos/vscode stable main" > /etc/apt/sources.list.d/vscode.list'
sudo apt-get update
sudo apt-get install code
```

#### Step 1.3: Install Dev Containers Extension
1. Open VS Code
2. Press `Ctrl+Shift+X` to open Extensions
3. Search for "Dev Containers" and install

#### Step 1.4: Install Git
```bash
sudo apt-get install git
```

---

### Verify Rancher Desktop Installation (All Platforms)

Open terminal/command prompt and run:
```bash
docker --version
```
**Expected output:** `Docker version 24.x.x or newer`

If you see the version, Rancher Desktop is working correctly! ✅

---

## 2. GitHub Account Setup

### Step 2.1: Create GitHub Account (if you don't have one)
1. Go to [https://github.com/](https://github.com/)
2. Click **Sign up**
3. Follow the registration process
4. Verify your email address

### Step 2.2: Sign In
1. Go to [https://github.com/](https://github.com/)
2. Click **Sign in**
3. Enter your credentials

---

## 3. SSH Key Generation

SSH keys allow secure authentication with GitHub without entering passwords.

### Windows Users

#### Step 3.1: Open PowerShell
1. Press `Win + X`
2. Select **Windows PowerShell** or **Terminal**

#### Step 3.2: Navigate to SSH Directory
```powershell
# Create .ssh directory if it doesn't exist
mkdir $HOME\.ssh -Force
cd $HOME\.ssh
```

#### Step 3.3: Generate SSH Key
```powershell
ssh-keygen -t ed25519 -C "your-email@example.com"
```
**Replace `your-email@example.com` with your actual GitHub email**

When prompted:
- **"Enter file in which to save the key":** Press `Enter` (uses default name `id_ed25519`)
- **"Enter passphrase":** Press `Enter` (no passphrase) or enter a secure passphrase
- **"Enter same passphrase again":** Press `Enter` or re-enter passphrase

#### Step 3.4: View Your Public Key
```powershell
cat $HOME\.ssh\id_ed25519.pub
```
Copy the entire output (starts with `ssh-ed25519` and ends with your email)

---

### macOS/Linux Users

#### Step 3.1: Open Terminal
- **macOS:** Press `Cmd + Space`, type "Terminal", press Enter
- **Linux:** Press `Ctrl + Alt + T`

#### Step 3.2: Navigate to SSH Directory
```bash
# Create .ssh directory if it doesn't exist
mkdir -p ~/.ssh
cd ~/.ssh
```

#### Step 3.3: Generate SSH Key
```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```
**Replace `your-email@example.com` with your actual GitHub email**

When prompted:
- **"Enter file in which to save the key":** Press `Enter` (uses default name `id_ed25519`)
- **"Enter passphrase":** Press `Enter` (no passphrase) or enter a secure passphrase
- **"Enter same passphrase again":** Press `Enter` or re-enter passphrase

#### Step 3.4: View Your Public Key
```bash
cat ~/.ssh/id_ed25519.pub
```
Copy the entire output (starts with `ssh-ed25519` and ends with your email)

---

### Step 3.5: Add SSH Key to GitHub (All Platforms)

1. Go to GitHub and sign in
2. Click your profile picture (top right) → **Settings**
3. In the left sidebar, click **SSH and GPG keys**
4. Click **New SSH key** (green button)
5. **Title:** Enter a descriptive name (e.g., "My Laptop")
6. **Key type:** Authentication Key
7. **Key:** Paste your public key (the output from Step 3.4)
8. Click **Add SSH key**
9. Enter your GitHub password if prompted

---

## 4. Fork & Clone Repository

### Step 4.1: Fork the Repository
1. Go to the project repository on GitHub: `https://github.com/original-owner/project-name`
2. Click the **Fork** button (top right)
3. Select your account as the destination
4. Wait for the fork to complete

### Step 4.2: Clone Your Fork

#### Windows (PowerShell)
```powershell
# Navigate to where you want to store the project
cd $HOME\Documents

# Clone your fork (replace YOUR-USERNAME with your GitHub username)
git clone git@github.com:YOUR-USERNAME/project-name.git

# Navigate into the project
cd project-name
```

#### macOS/Linux (Terminal)
```bash
# Navigate to where you want to store the project
cd ~/Documents

# Clone your fork (replace YOUR-USERNAME with your GitHub username)
git clone git@github.com:YOUR-USERNAME/project-name.git

# Navigate into the project
cd project-name
```

**First-time SSH connection:** If you see "Are you sure you want to continue connecting?", type `yes` and press Enter.

---

## 5. Configure Dev Container

### Step 5.1: Open Project in VS Code
1. Open VS Code
2. Go to **File → Open Folder**
3. Navigate to your cloned project folder (`project-name`)
4. Click **Select Folder**

### Step 5.2: Customize Configuration Files

#### Update `devcontainer.json`

1. Open `.devcontainer/devcontainer.json` in VS Code
2. Find the `postCreateCommand` line
3. Update these values:
   - Replace `'Your Name'` with your actual name
   - Replace `'your-email@example.com'` with your GitHub email
   - Replace `git@github.com:YOUR-USERNAME/project-name.git` with your fork's SSH URL

**Example:**
```json
"postCreateCommand": "cp -r /home/vscode/.ssh-personal /home/vscode/.ssh && chmod 600 /home/vscode/.ssh/id_* && git config --global --add safe.directory /workspace && git config --global user.name 'John Doe' && git config --global user.email 'john.doe@example.com' && git remote add origin git@github.com:johndoe/awesome-project.git || true && echo 'Personal Git configured!' && mvn -version && node -v && echo 'Dev Container Ready To Go!'"
```

4. Save the file (`Ctrl+S` or `Cmd+S`)

---

## 6. First-Time Container Setup

### Step 6.1: Ensure Rancher Desktop is Running
- Check that Rancher Desktop is running (icon in system tray/menu bar)
- Status should show "Running" or green indicator
- If not running, launch Rancher Desktop and wait for it to start

### Step 6.2: Open in Dev Container
1. In VS Code, press `F1` (or `Cmd+Shift+P` on Mac)
2. Type: **Dev Containers: Reopen in Container**
3. Press `Enter`

**What happens next:**
- Rancher Desktop will download base images (this takes 5-15 minutes on first run)
- Container will be built with Java 21, Maven, Node.js, and all dependencies
- Your SSH keys will be copied into the container
- Git configuration will be set up
- Terminal will show "Dev Container Ready To Go!" when complete

**Be patient!** The first build takes time. Subsequent rebuilds are much faster.

### Step 6.3: Verify SSH Connection to GitHub

Once the container is ready, open the terminal in VS Code (`` Ctrl+` `` or `` Cmd+` ``) and run:

```bash
ssh -T git@github.com
```

**Expected scenarios:**

**A. First-time connection:**
```
The authenticity of host 'github.com (20.207.73.82)' can't be established.
ECDSA key fingerprint is SHA256:p2QAMXNIC1TJYWeIOttrVc98/R1BUFWu3/LiyKgUfQM.
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```
Type `yes` and press Enter.

**B. Success message:**
```
Hi YOUR-USERNAME! You've successfully authenticated, but GitHub does not provide shell access.
```
✅ **SSH is working correctly!**

**C. Permission denied:**
```
git@github.com: Permission denied (publickey).
```
❌ **SSH key issue** - See [Common Issues](#9-common-issues--solutions)

---

## 7. Verify Installation

Run these commands in the VS Code terminal to verify everything is installed:

```bash
# Check Java version
java -version
# Expected: openjdk version "21.0.x"

# Check Maven version
mvn -version
# Expected: Apache Maven 3.x.x

# Check Node.js version
node -v
# Expected: v20.x.x

# Check npm version
npm -v
# Expected: 10.x.x

# Check Docker is accessible
docker --version
# Expected: Docker version 24.x.x or newer

# Check Git configuration
git config --list | grep user
# Expected: user.name=Your Name
#          user.email=your-email@example.com

# Check SSH keys
ls -la ~/.ssh/
# Expected: id_ed25519 and id_ed25519.pub files present

# Check Git remote
git remote -v
# Expected: origin  git@github.com:YOUR-USERNAME/project-name.git (fetch)
#          origin  git@github.com:YOUR-USERNAME/project-name.git (push)
```

If all commands return expected results, you're ready to develop! 🎉

---

## 8. Daily Development Workflow

### Starting Your Work Session

#### Step 8.1: Start Rancher Desktop
- Make sure Rancher Desktop is running (check system tray/menu bar icon)
- Status should show "Running"

#### Step 8.2: Open Project in Container
1. Open VS Code
2. **File → Open Recent** → Select your project
3. VS Code should automatically reopen in the container
4. If not, press `F1` → **Dev Containers: Reopen in Container**

#### Step 8.3: Pull Latest Changes
```bash
# Get the latest code from GitHub
git pull origin main
```
(Replace `main` with `master` if your repository uses that branch name)

---

### Making Changes

#### Step 8.4: Create a New Branch (Recommended)
```bash
# Create and switch to a new branch
git checkout -b feature/my-new-feature
```

#### Step 8.5: Make Your Code Changes
- Edit files in VS Code
- The container automatically handles compilation and hot-reload

#### Step 8.6: Test Your Changes
```bash
# Run tests
mvn test

# Build the project
mvn clean install

# Run the application (example - adjust to your project)
mvn spring-boot:run
```

---

### Committing Changes

#### Step 8.7: Check Status
```bash
# See which files have changed
git status
```

#### Step 8.8: Stage Files
```bash
# Add all changed files
git add .

# Or add specific files
git add src/main/java/com/example/MyFile.java
```

#### Step 8.9: Commit Changes
```bash
# Commit with a descriptive message
git commit -m "Add new feature: user authentication"
```

**Good commit message examples:**
- `"Fix bug in payment processing"`
- `"Add unit tests for UserService"`
- `"Update documentation for API endpoints"`

#### Step 8.10: Push to GitHub
```bash
# Push your branch to GitHub
git push origin feature/my-new-feature
```

---

### Creating a Pull Request

#### Step 8.11: Open Pull Request on GitHub
1. Go to your fork on GitHub: `https://github.com/YOUR-USERNAME/project-name`
2. GitHub will show a yellow banner: **"Compare & pull request"**
3. Click that button
4. **Base repository:** Original project (where you forked from)
5. **Base branch:** `main` (or `master`)
6. **Head repository:** Your fork
7. **Compare branch:** `feature/my-new-feature`
8. Add a title and description explaining your changes
9. Click **Create pull request**

---

### Ending Your Work Session

#### Step 8.12: Commit and Push Any Changes
```bash
git add .
git commit -m "Work in progress: feature implementation"
git push origin feature/my-new-feature
```

#### Step 8.13: Close VS Code
- Simply close VS Code - the container will stop automatically
- Your work is saved in your project folder and on GitHub
- Rancher Desktop can continue running in the background

---

## 9. Common Issues & Solutions

### Issue 1: "Permission denied (publickey)" when connecting to GitHub

**Symptoms:**
```bash
$ ssh -T git@github.com
git@github.com: Permission denied (publickey).
```

**Causes & Solutions:**

#### A. SSH key not added to GitHub
**Fix:**
1. Display your public key:
   - **Windows:** `cat $HOME\.ssh\id_ed25519.pub` (PowerShell)
   - **Mac/Linux:** `cat ~/.ssh/id_ed25519.pub` (Terminal)
2. Copy the output
3. Go to GitHub → Settings → SSH and GPG keys → New SSH key
4. Paste and save

#### B. SSH key has wrong name
**Fix:**
1. Check key names on your host machine:
   - **Windows:** `ls $HOME\.ssh\` (PowerShell)
   - **Mac/Linux:** `ls ~/.ssh/` (Terminal)
2. If your key is named something other than `id_ed25519` (e.g., `id_ed25519_custom`):
   - **Windows:** Rename in `C:\Users\YourUsername\.ssh\`
   - **Mac/Linux:** `mv ~/.ssh/id_ed25519_custom ~/.ssh/id_ed25519`
3. Rebuild container: `F1` → **Dev Containers: Rebuild Container**

#### C. SSH key has wrong permissions (Linux/Mac only)
**Fix inside container:**
```bash
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

---

### Issue 2: "Cannot connect to Docker daemon"

**Symptoms:**
```
Cannot connect to the Docker daemon at unix:///var/run/docker.sock
```

**Cause:** Rancher Desktop is not running or dockerd is not selected.

**Solution:**
1. Launch Rancher Desktop
2. Wait for status to show "Running"
3. Verify container runtime:
   - Open Rancher Desktop Preferences
   - Go to **Container Engine**
   - Ensure **dockerd (moby)** is selected
   - If you changed it, click **Apply** and wait for restart
4. Restart VS Code and try again

---

### Issue 3: "error: remote origin already exists"

**Symptoms:**
```
error: remote origin already exists.
Personal Git configured!
```

**Cause:** The `postCreateCommand` tries to add the remote every time the container starts. This is normal!

**Solution:** This is not an error - it's expected behavior. The `|| true` at the end of the command means "ignore this error." Just continue working normally.

---

### Issue 4: "divergent branches" when pulling

**Symptoms:**
```bash
$ git pull origin main
hint: You have divergent branches and need to specify how to reconcile them.
fatal: Need to specify how to reconcile divergent branches.
```

**Cause:** Your local commits and remote commits have diverged.

**Solution:**

**Option A - Merge (Recommended):**
```bash
git config pull.rebase false
git pull origin main
```
This creates a merge commit combining both histories.

**Option B - Rebase:**
```bash
git config pull.rebase true
git pull origin main
```
This replays your local commits on top of the remote commits.

**Option C - Force reset (⚠️ DESTROYS LOCAL COMMITS):**
```bash
git reset --hard origin/main
```
Only use this if you want to discard all local changes!

---

### Issue 5: Container build fails or hangs

**Solution:**

1. **Restart Rancher Desktop:**
   - Quit Rancher Desktop completely
   - Start Rancher Desktop again
   - Wait for it to fully start (status shows "Running")

2. **Rebuild container with clean slate:**
   - Press `F1` in VS Code
   - Type: **Dev Containers: Rebuild Container Without Cache**
   - Press Enter

3. **Check Rancher Desktop resources:**
   - Open Rancher Desktop → Preferences → Virtual Machine
   - Ensure at least:
     - **CPUs:** 2
     - **Memory:** 4 GB
     - **Disk:** 10 GB available

---

### Issue 6: Files showing "U" badge (untracked)

**Symptoms:** Files in VS Code Source Control tab show a "U" next to them.

**Cause:** Files are not tracked by Git yet.

**Solution:**
```bash
# Add files to Git
git add .

# Commit them
git commit -m "Add untracked files"

# Push to GitHub
git push origin main
```

---

### Issue 7: Lost commits after container rebuild

**Symptoms:** Your commits disappeared after rebuilding the container.

**Cause:** Commits are usually not lost - they're in the reflog.

**Solution:**
```bash
# View all recent commit history (including "lost" commits)
git reflog

# Output example:
# a1b2c3d HEAD@{0}: reset: moving to origin/main
# e4f5g6h HEAD@{1}: commit: My lost commit  <-- This one!
# i7j8k9l HEAD@{2}: commit: Another commit

# Recover the lost commit
git reset --hard e4f5g6h

# Or create a new branch from it
git branch recovered-work e4f5g6h
git checkout recovered-work
```

---

### Issue 8: Maven/Node commands not found

**Symptoms:**
```bash
$ mvn -version
bash: mvn: command not found
```

**Cause:** Container didn't build properly or PATH is not set.

**Solution:**
1. Rebuild container: `F1` → **Dev Containers: Rebuild Container**
2. If still not working, check the Dockerfile:
   - Open `.devcontainer/Dockerfile`
   - Ensure Maven installation line is present:
     ```dockerfile
     RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*
     ```
3. Save and rebuild again

---

### Issue 9: VS Code extensions not working in container

**Symptoms:** Java/Spring extensions show errors or don't work.

**Cause:** Extensions need to be installed in the container, not just the host.

**Solution:**
1. Open `.devcontainer/devcontainer.json`
2. Check that extensions are listed under `customizations.vscode.extensions`:
   ```json
   "customizations": {
     "vscode": {
       "extensions": [
         "vscjava.vscode-java-pack",
         "pivotal.vscode-spring-boot"
       ]
     }
   }
   ```
3. Save and rebuild: `F1` → **Dev Containers: Rebuild Container**

---

### Issue 10: Port already in use

**Symptoms:**
```
Error: Port 8080 is already in use
```

**Cause:** Another application is using the port.

**Solution:**

**Find and kill the process:**

**Windows (PowerShell):**
```powershell
# Find process using port 8080
netstat -ano | findstr :8080

# Kill process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

**Mac/Linux:**
```bash
# Find process using port 8080
lsof -i :8080

# Kill process (replace PID with actual process ID)
kill -9 <PID>
```

**Or change your application's port:**
- Edit `application.properties` or `application.yml`
- Change `server.port=8080` to another port like `8081`

---

### Issue 11: Rancher Desktop-Specific Issues

#### A. "dockerd not responding"
**Fix:**
1. Open Rancher Desktop Preferences
2. Go to **Container Engine**
3. Click **Reset Kubernetes** or toggle between containerd and dockerd
4. Restart Rancher Desktop

#### B. Slow performance on Windows
**Fix:**
1. Ensure WSL2 is enabled (not Hyper-V)
2. Increase resources in Preferences → Virtual Machine
3. Consider moving project files into WSL2 filesystem for better performance

#### C. "Permission denied" on Linux
**Fix:**
```bash
# Add your user to docker group
sudo usermod -aG docker $USER

# Log out and log back in for changes to take effect
```

---

## Additional Resources

### Useful Commands Reference

```bash
# Git commands
git status                    # Check repository status
git log --oneline -10        # View last 10 commits
git branch                   # List branches
git checkout -b feature/new  # Create and switch to new branch
git merge main               # Merge main into current branch
git remote -v                # View remote repositories

# Maven commands
mvn clean                    # Clean build artifacts
mvn compile                  # Compile source code
mvn test                     # Run tests
mvn package                  # Create JAR/WAR file
mvn clean install            # Clean, compile, test, and install
mvn spring-boot:run          # Run Spring Boot application

# Docker commands (inside container)
docker ps                    # List running containers
docker images                # List downloaded images
docker-compose up -d         # Start services defined in docker-compose.yml
docker-compose down          # Stop services

# Node/npm commands
npm install                  # Install dependencies
npm run dev                  # Run development server
npm run build                # Build for production
npm test                     # Run tests
```

### Container Management

```bash
# Rebuild container
# F1 → Dev Containers: Rebuild Container

# Rebuild without cache (clean build)
# F1 → Dev Containers: Rebuild Container Without Cache

# Open new terminal in running container
# Ctrl+` (or Cmd+` on Mac)

# Exit container but keep VS Code open
# F1 → Dev Containers: Reopen Folder Locally

# View container logs
# F1 → Dev Containers: Show Container Log
```

### Why Rancher Desktop?

**Rancher Desktop vs Docker Desktop:**
- ✅ **Fully open-source** (Apache 2.0 license)
- ✅ **No licensing fees** for commercial use
- ✅ **Kubernetes-native** with k3s built-in
- ✅ **Lightweight** and faster startup
- ✅ **Choice of container runtime** (dockerd or containerd)
- ✅ **Cross-platform** (Windows, macOS, Linux)

### Learning Resources

- **Rancher Desktop Docs:** [https://docs.rancherdesktop.io/](https://docs.rancherdesktop.io/)
- **Git Tutorial:** [https://git-scm.com/book/en/v2](https://git-scm.com/book/en/v2)
- **Maven Guide:** [https://maven.apache.org/guides/](https://maven.apache.org/guides/)
- **Docker Documentation:** [https://docs.docker.com/](https://docs.docker.com/)
- **VS Code Dev Containers:** [https://code.visualstudio.com/docs/devcontainers/containers](https://code.visualstudio.com/docs/devcontainers/containers)
- **Spring Boot:** [https://spring.io/guides](https://spring.io/guides)

---

## Getting Help

If you encounter issues not covered in this guide:

1. **Check the project's issues on GitHub:** Someone may have already solved your problem
2. **Rancher Desktop GitHub:** [https://github.com/rancher-sandbox/rancher-desktop/issues](https://github.com/rancher-sandbox/rancher-desktop/issues)
3. **Search Stack Overflow:** Most common issues have solutions there
4. **Ask in project discussions:** Create a new discussion on the GitHub repository
5. **Open an issue:** If you believe it's a bug, open an issue with:
   - Operating system and version
   - Rancher Desktop version
   - VS Code version
   - Complete error message
   - Steps to reproduce

---

## Contributing

Once your development environment is set up and working:

1. Read `CONTRIBUTING.md` (if available in the repository)
2. Check the project's issue tracker for "good first issue" labels
3. Follow the code style and conventions used in the project
4. Write tests for new features
5. Update documentation for significant changes
6. Be respectful and patient in code reviews

---

**Happy Coding! 🚀**

---

*Last updated: January 2026*
*Using Rancher Desktop as the container runtime*