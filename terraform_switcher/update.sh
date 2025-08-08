#!/bin/bash

# Script: update.sh
# Purpose: Downloads and runs the Terraform Switcher install script to install or update Terraform Switcher to the latest version.
# Usage: ./update.sh

set -e

# Check if the script is run with root privileges
if [ "$EUID" -ne 0 ]; then
  echo "Please run this script with sudo: sudo ./update.sh"
  exit 1
fi

# Create a temporary directory that will be automatically deleted on script exit
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

# Create a tfswitch folder in the temp directory
INSTALL_DIR="$TMP_DIR/tfswitch"
mkdir -p "$INSTALL_DIR"

# Download the installer to the tfswitch folder
INSTALL_SCRIPT="$INSTALL_DIR/install.sh"
echo "Downloading installer to $INSTALL_SCRIPT..."
wget https://raw.githubusercontent.com/warrensbox/terraform-switcher/master/install.sh -O "$INSTALL_SCRIPT"

# Make the install script executable for the user
chmod u+x "$INSTALL_SCRIPT"

# Run the install.sh script
echo "Running the installer..."
"$INSTALL_SCRIPT"
