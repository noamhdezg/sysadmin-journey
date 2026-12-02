#!/bin/bash

# System information
fecha=$(date)
usuario=$(whoami)
directorio=$(pwd)
hostname=$(hostname)
shell=$(basename "$SHELL")

echo "================================"
echo "       SYSTEM INFORMATION"
echo "================================"

# User input
read -rp "Enter your name: " nombre
read -rp "Enter your job title: " puesto

# Display information
echo ""
echo "Hello, $nombre!"
echo "Job title: $puesto"

echo ""
echo "Current date: $fecha"
echo "System user: $usuario"
echo "Hostname: $hostname"
echo "Current directory: $directorio"
echo "Shell: $shell"

echo ""
echo "Script executed successfully."
