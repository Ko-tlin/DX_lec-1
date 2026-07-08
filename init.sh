#!/bin/bash

# Instant exit when failure running the script
set -e

# Venv name variable
VENV_DIR="venv"


echo "Checking if venv exists"

# Create venv if venv is no exists.
if [ ! -d "$VENV_DIR" ]; then
    echo "VEnv '$VENV_DIR' is not found. Creating VEnv '$VENV_DIR'..."
    python -m venv $VENV_DIR
    echo "Successfully Create VEnv '$VENV_DIR'"
fi


# Activate venv
echo "Activating VEnv '$VENV_DIR'..."
source "$VENV_DIR/Scripts/activate"


# Updating pip
echo "Updating pip..."
pip install --upgrade pip

# Adding dependencies for VEnv
if [ -f "requirements.txt" ]; then
    echo "Installing from 'requirements.txt'. Please wait for to install dependencies."
    pip install -r requirements.txt
else
    echo "requirements.txt is not found. Installing is skipped."
fi

echo "Successfully create VEnv and install dependencies"
echo "If you want run commands in VEnv, Do the command; 'source $VENV_DIR/bin/activate' yourself."

