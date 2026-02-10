#!/bin/bash

echo "Script to install git"
echo "Installation started"

if [ "$(uname)" == "Linux" ]; then
    echo "Installing git on Linux..."
    yum install git -y
elif [ "$(uname)" == "Darwin" ]; then
    echo "Installing git on macOS..."
    brew install git
else
    echo "Unsupported OS. Not installing."
fi