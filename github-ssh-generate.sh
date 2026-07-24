#!/bin/bash

echo "==========================================="
echo "      GitHub SSH Account Setup Wizard"
echo "==========================================="
echo

# Email
read -p "Enter your GitHub Email: " EMAIL

# Key name
read -p "Enter SSH key name (personal/work): " KEY_NAME

KEY_PATH="$HOME/.ssh/$KEY_NAME"

echo

# Generate SSH Key
if [ -f "$KEY_PATH" ]; then
    echo "SSH key already exists."
else
    ssh-keygen -t ed25519 -C "$EMAIL" -f "$KEY_PATH" -N ""
fi

echo

# Start ssh-agent
eval "$(ssh-agent -s)" >/dev/null

# Add Key
ssh-add "$KEY_PATH"

echo
echo "==========================================="
echo "Copy the Public Key Below"
echo "==========================================="
cat "$KEY_PATH.pub"

echo
echo "==========================================="
echo "Add the above key to GitHub"
echo "GitHub -> Settings -> SSH and GPG Keys"
echo "==========================================="
echo

while true
do
    read -p "Have you added the SSH key? (1 = Yes, 0 = No): " STATUS

    if [ "$STATUS" = "1" ]; then
        break
    elif [ "$STATUS" = "0" ]; then
        echo
        echo "Please add the key to GitHub first."
        echo "Press 1 once completed."
    else
        echo "Invalid input."
    fi
done

echo
read -p "Enter your GitHub username: " USERNAME

echo
read -p "Enter your local repository path: " REPO

HOST_ALIAS="github-$KEY_NAME"

mkdir -p ~/.ssh

CONFIG_FILE="$HOME/.ssh/config"

if ! grep -q "Host $HOST_ALIAS" "$CONFIG_FILE" 2>/dev/null
then
cat >> "$CONFIG_FILE" <<EOF

Host $HOST_ALIAS
    HostName github.com
    User git
    IdentityFile $KEY_PATH
    IdentitiesOnly yes
EOF
fi

echo
cd "$REPO" || {
    echo "Repository not found."
    exit 1
}

REMOTE=$(git remote get-url origin)

NEW_REMOTE=$(echo "$REMOTE" | sed "s/github.com/$HOST_ALIAS/")

git remote set-url origin "$NEW_REMOTE"

echo
echo "Remote updated:"
git remote -v

echo
echo "Configure Local Git Identity"

read -p "Git User Name: " GIT_NAME
read -p "Git Email: " GIT_EMAIL

git config user.name "$GIT_NAME"
git config user.email "$GIT_EMAIL"

echo
echo "Testing SSH Connection..."
ssh -T git@$HOST_ALIAS

echo
echo "==========================================="
echo "Local Git Configuration"
echo "==========================================="

echo "User Name : $(git config user.name)"
echo "Email     : $(git config user.email)"

echo
echo "==========================================="
echo "🎉 You're Ready To Go!"
echo "==========================================="

echo
echo "Clone new repositories using:"
echo
echo "git clone git@$HOST_ALIAS:$USERNAME/repository.git":
