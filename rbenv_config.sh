#!/bin/bash

# Script to add rbenv source to .zshrc

# Define the source line we want to add
SOURCE_LINE="source ~/zshrc_sources/.rbenv_source"

# Check if .zshrc exists
if [ ! -f ~/.zshrc ]; then
    echo "Error: ~/.zshrc file does not exist"
    exit 1
fi

# Check if the rbenv source line already exists in .zshrc
if grep -q "\.rbenv_source" ~/.zshrc; then
    echo "The rbenv source line already exists in ~/.zshrc"
    echo "No changes were made."
else
    # Add the source line to the end of .zshrc
    echo "" >> ~/.zshrc
    echo "# rbenv source configuration" >> ~/.zshrc
    echo "$SOURCE_LINE" >> ~/.zshrc
    echo "Added rbenv source line to ~/.zshrc"
    echo "To apply changes, run: source ~/.zshrc"
fi
