# GitHub SSH Account Setup Wizard

## Overview

This Bash script automates the setup of a GitHub SSH account for a local Git repository. It generates an SSH key, configures the SSH agent, creates an SSH configuration entry, updates the repository's remote URL, and sets the local Git identity.

It is useful for developers managing multiple GitHub accounts (such as personal and work accounts) on the same machine.

---

## Features

- Generates a new Ed25519 SSH key
- Starts the SSH agent and adds the SSH key
- Displays the public key for GitHub registration
- Waits for confirmation after adding the key to GitHub
- Creates an SSH host alias in `~/.ssh/config`
- Updates the repository remote to use the SSH alias
- Configures local Git username and email
- Tests the SSH connection
- Displays the configured Git identity

---

## Prerequisites

Ensure the following are installed:

- Git
- OpenSSH
- Bash

Verify installation:

```bash
git --version
ssh -V
bash --version
```

---

## Usage

### 1. Save the Script

Save the script as:

```text
github-ssh-setup.sh
```

### 2. Make it Executable

```bash
chmod +x github-ssh-setup.sh
```

### 3. Run the Script

```bash
./github-ssh-setup.sh
```

---

## Information Required

During execution, the script will ask for:

- GitHub email
- SSH key name (example: `personal` or `work`)
- GitHub username
- Local repository path
- Local Git username
- Local Git email

---

## What the Script Does

### Generate SSH Key

Creates an Ed25519 SSH key:

```bash
ssh-keygen -t ed25519
```

If the key already exists, it will reuse the existing key.

---

### Start SSH Agent

Starts the SSH authentication agent.

```bash
eval "$(ssh-agent -s)"
```

---

### Add SSH Key

Adds the generated SSH key to the SSH agent.

```bash
ssh-add ~/.ssh/<key_name>
```

---

### Display Public Key

Prints the public SSH key.

Copy this key and add it to your GitHub account:

1. Open GitHub.
2. Go to **Settings**.
3. Select **SSH and GPG Keys**.
4. Click **New SSH Key**.
5. Paste the copied public key.
6. Save the key.

---

### Configure SSH Host Alias

Creates an entry similar to:

```text
Host github-personal
    HostName github.com
    User git
    IdentityFile ~/.ssh/personal
    IdentitiesOnly yes
```

This allows multiple GitHub accounts to coexist.

---

### Update Git Remote

Changes the repository remote from:

```text
git@github.com:username/repository.git
```

to

```text
git@github-personal:username/repository.git
```

where `github-personal` is the configured SSH host alias.

---

### Configure Local Git Identity

Sets repository-specific Git configuration:

```bash
git config user.name "Your Name"
git config user.email "your@email.com"
```

These settings apply only to the current repository.

---

### Test SSH Connection

Runs:

```bash
ssh -T git@github-personal
```

to verify the SSH configuration.

---

## Example Workflow

```text
Enter your GitHub Email:
john@example.com

Enter SSH key name:
personal

Have you added the SSH key?
1

Enter your GitHub username:
johnsmith

Enter your local repository path:
/home/john/projects/sample-project

Git User Name:
John Smith

Git Email:
john@example.com
```

---

## Project Structure

```text
.
├── github-ssh-setup.sh
└── README.md
```

---

## Notes

- Existing SSH keys are not overwritten.
- Existing SSH host aliases are not duplicated.
- Git username and email are configured only for the selected repository.
- The script assumes the repository already has an `origin` remote.

---

## License

This project is available under the MIT License.