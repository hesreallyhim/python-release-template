#!/bin/bash

# Quick setup script for the Python Release Template

echo "🚀 Python Release Template - Quick Setup"
echo "========================================"
echo ""

# Check for required tools
echo "📋 Checking prerequisites..."

# Check Python
if command -v python3 &> /dev/null; then
    echo "✅ Python3 found: $(python3 --version)"
else
    echo "❌ Python3 not found. Please install Python 3.11+"
    exit 1
fi

# Check pip
if command -v pip3 &> /dev/null; then
    echo "✅ pip3 found"
else
    echo "❌ pip3 not found. Please install pip"
    exit 1
fi

# Check git
if command -v git &> /dev/null; then
    echo "✅ Git found: $(git --version)"
else
    echo "❌ Git not found. Please install git"
    exit 1
fi

# Check GitHub CLI (optional but recommended)
if command -v gh &> /dev/null; then
    echo "✅ GitHub CLI found"
else
    echo "⚠️  GitHub CLI not found (optional, but recommended for releases)"
    echo "   Install from: https://cli.github.com/"
fi

echo ""
echo "📦 Installing cookiecutter..."
pip3 install --user cookiecutter

echo ""
echo "✨ Setup complete!"
echo ""
echo "To create a new project from this template, run:"
echo "  cookiecutter $(pwd)"
echo ""
echo "Or use directly from GitHub:"
echo "  cookiecutter https://github.com/hesreallyhim/python-release-template"
echo ""
echo "For more information, see README.md"
