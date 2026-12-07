#!/bin/bash
 
# Linux User Creation Script
 
echo "===================================="
echo "       LINUX USER CREATION"
echo "===================================="
 
# Ask for username
read -p "Enter username: " username
 
# Check whether username is empty
if [ -z "$username" ]; then
    echo "Error: Username cannot be empty."
    exit 1
fi
 
# Check whether user already exists
if id "$username" &>/dev/null; then
    echo "User '$username' already exists."
    exit 1
fi
 
# Create user with home directory
sudo useradd -m -s /bin/bash "$username"
 
# Check whether user creation succeeded
if [ $? -ne 0 ]; then
    echo "Error: User creation failed."
    exit 1
fi
 
echo "User created successfully."
 
# Set password
sudo passwd "$username"
 
# Create group if it does not exist
if ! getent group developers >/dev/null; then
    sudo groupadd developers
fi
 
# Add user to developers group
sudo usermod -aG developers "$username"
 
# Display user information
echo ""
echo "USER DETAILS"
id "$username"
 
echo ""
echo "Home directory:"
getent passwd "$username" | cut -d: -f6
 
echo ""
echo "User creation completed."
