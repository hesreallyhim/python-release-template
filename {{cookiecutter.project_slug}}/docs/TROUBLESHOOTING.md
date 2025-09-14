# Troubleshooting Guide

## Common Issues and Solutions

### GitHub CLI Issues

#### Problem: "GitHub CLI (gh) is not installed"
**Solution:**
```bash
# macOS
brew install gh

# Linux
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh

# Windows
winget install --id GitHub.cli
```

#### Problem: "Not authenticated with GitHub"
**Solution:**
```bash
gh auth login
# Follow the prompts to authenticate
```

### Version Issues

#### Problem: "Tag vX.X.X already exists"
**Solution:**
You need to bump the version before releasing:
```bash
make version-bump-patch  # or minor/major
```

#### Problem: Version mismatch between files
**Solution:**
Ensure version is synchronized:
```bash
make version-show  # Check current version
# Manually fix any mismatches in pyproject.toml and __version__.py
```

### PyPI Issues

#### Problem: "The credential associated with user '__token__' isn't allowed to upload"
**Solution:**
1. Check your PyPI API token has upload permissions
2. For trusted publishing, ensure GitHub repository is configured in PyPI settings
3. Verify environment names match (`pypi` and `testpypi`)

#### Problem: "Invalid distribution file"
**Solution:**
```bash
make clean        # Remove old build artifacts
make build-check  # Rebuild and validate
```

#### Problem: Package not appearing on PyPI after release
**Solution:**
1. Check GitHub Actions tab for workflow status
2. Verify trusted publishing is configured
3. Wait a few minutes - PyPI indexing can take time
4. Check https://pypi.org/project/{{cookiecutter.project_slug}}/

### Git Issues

#### Problem: "Uncommitted changes detected"
**Solution:**
```bash
git status          # Check what's changed
git add -A          # Stage changes
git commit -m "..." # Commit changes
# OR
git stash          # Temporarily store changes
```

#### Problem: "Not on main branch"
**Solution:**
```bash
git checkout main
git pull origin main
```

### Build Issues

#### Problem: "No module named 'build'"
**Solution:**
```bash
pip install --upgrade build
# Or use the virtual environment
make venv
make install-dev
```

#### Problem: "No module named 'twine'"
**Solution:**
```bash
pip install --upgrade twine
# Or use the Makefile
make build-check  # This installs twine automatically
```

### Testing Issues

#### Problem: Tests failing
**Solution:**
```bash
# Run tests with verbose output
pytest -vv

# Run specific test
pytest tests/test_version.py::test_version_format

# Check test coverage
make test-cov
```

#### Problem: Type checking errors
**Solution:**
```bash
# Run mypy with more details
mypy --show-error-codes {{cookiecutter.package_name}}

# Ignore specific errors if needed (in pyproject.toml)
```

### Makefile Issues

#### Problem: "make: command not found"
**Solution:**
- **macOS**: Should be pre-installed with Xcode Command Line Tools
- **Linux**: `sudo apt-get install build-essential` or `sudo yum install make`
- **Windows**: Use WSL or install GNU Make for Windows

#### Problem: Makefile syntax errors
**Solution:**
Ensure you're using tabs (not spaces) for indentation in Makefile recipes.

### Virtual Environment Issues

#### Problem: "venv/bin/python: No such file or directory"
**Solution:**
```bash
make clean-venv  # Remove existing venv
make venv        # Recreate virtual environment
make install-dev # Reinstall dependencies
```

### Release Doctor Issues

#### Problem: Release doctor shows warnings
**Solution:**
Address each warning individually:
- Uncommitted changes: commit or stash
- Wrong branch: switch to main
- Missing tools: install as indicated
- Version conflicts: resolve with version-bump commands

## Getting More Help

If you encounter issues not covered here:

1. Check existing issues: https://github.com/{{cookiecutter.github_username}}/{{cookiecutter.project_slug}}/issues
2. Create a new issue with:
   - Clear description of the problem
   - Steps to reproduce
   - Output of `make release-doctor`
   - Error messages (full traceback)
   - Your environment (OS, Python version)

## Quick Debug Commands

```bash
# Check system state
make release-doctor

# Verify git state
git status
git branch
git log --oneline -5

# Check Python environment
which python
python --version
pip list

# Test build process
make clean
make build-check

# Simulate release
make release-dry-patch
```
