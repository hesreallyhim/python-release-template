# Release Guide for {{cookiecutter.project_name}}

This guide provides detailed instructions for releasing new versions to PyPI.

## Quick Start

**Pre-flight check:**

```bash
make release-doctor  # Check system health and prerequisites
```

**Safe one-command releases (recommended):**

```bash
make release-patch-safe  # Bug fixes (0.0.X) with safety checks
make release-minor-safe  # New features (0.X.0) with safety checks
make release-major-safe  # Breaking changes (X.0.0) with safety checks
```

**Standard releases (without safety checks):**

```bash
make release-patch  # Bug fixes (0.0.X)
make release-minor  # New features (0.X.0)
make release-major  # Breaking changes (X.0.0)
```

These commands handle everything: version bump → commit → push → GitHub release → PyPI deployment.

**Testing before release:**

```bash
# Test what will happen (dry-run)
make release-dry-patch  # Simulate patch release
make release-dry-minor  # Simulate minor release
make release-dry-major  # Simulate major release
make gh-release-dry     # Simulate GitHub release creation

# Deploy to TestPyPI first
make gh-release-test    # Safe testing on TestPyPI
```

## Release Methods

This project supports two release methods:

1. **GitHub Actions (Recommended)**: Automated deployment via GitHub Releases
2. **Manual Release**: Direct upload from your local machine

## Pre-Release Health Check

Before any release, run the release doctor to check your system:

```bash
make release-doctor
```

This comprehensive health check verifies:
- ✅ GitHub CLI installation and authentication
- ✅ Git repository state (uncommitted changes, branch)
- ✅ Version status and available tags
- ✅ Python environment and build tools
- ✅ GitHub repository and workflow configuration

## Testing Your Release (Dry-Run)

Before making an actual release, test what will happen:

```bash
# See what a patch release would do
make release-dry-patch

# Test GitHub release creation
make gh-release-dry

# Run pre-release safety checks
make release-safety-check
```

These commands simulate the entire release process without making any changes.

## Method 1: GitHub Actions (Recommended)

### Prerequisites

1. **GitHub Repository Access**: Push access to the repository
2. **Trusted Publishing**: Configure in PyPI project settings (no tokens needed!)

### Setting Up Trusted Publishing

1. Go to [PyPI.org](https://pypi.org) and log in
2. Navigate to your project (or create it)
3. Go to "Publishing" → "Add a new publisher"
4. Enter:
   - Owner: `{{cookiecutter.github_username}}`
   - Repository: `{{cookiecutter.project_slug}}`
   - Workflow: `publish.yml`
   - Environment: `pypi`
5. Repeat for TestPyPI with environment: `testpypi`

### Quick Release Commands

The easiest and safest way to release is using the safe all-in-one commands:

```bash
# Safe releases with automatic safety checks (recommended)
make release-patch-safe  # Bug fixes (0.0.X)
make release-minor-safe  # New features (0.X.0)
make release-major-safe  # Breaking changes (X.0.0)

# Or standard releases without safety checks
make release-patch       # Bug fixes (0.0.X)
make release-minor       # New features (0.X.0)
make release-major       # Breaking changes (X.0.0)
```

These commands automatically:
1. Bump the version
2. Commit changes
3. Push to GitHub
4. Create a GitHub release
5. Trigger PyPI deployment

### Step-by-Step Workflow

For more control over the release process:

1. **Check System Health**:
   ```bash
   make release-doctor      # Comprehensive pre-flight check
   make release-safety-check  # Quick safety validation
   ```

2. **Test First (Optional but Recommended)**:
   ```bash
   make release-dry-patch   # Simulate the release
   make gh-release-dry      # Check if release would succeed
   ```

3. **Bump Version**:
   ```bash
   make version-bump-patch  # or minor/major
   ```

4. **Create GitHub Release**:
   ```bash
   # Safe release with checks (recommended)
   make gh-release-safe

   # Standard release
   make gh-release

   # Or create a draft to review first
   make gh-release-draft
   ```

5. **Monitor Deployment**:
   - The command outputs links to:
     - GitHub Actions progress
     - PyPI package page
   - Package appears on PyPI within minutes

### Testing with GitHub Actions

Before a production release, test on TestPyPI:

```bash
make gh-release-test
```

This triggers the TestPyPI workflow and provides installation instructions.

**Test Installation**
```bash
pip install -i https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ {{cookiecutter.project_slug}}
```

## Method 2: Manual Release

### Prerequisites

1. **PyPI Account**: Create an account at [pypi.org](https://pypi.org)
2. **TestPyPI Account** (optional): Create an account at [test.pypi.org](https://test.pypi.org)
3. **API Tokens**: Generate API tokens for both PyPI and TestPyPI
4. **Configure Authentication**: Set up your `~/.pypirc` file:

```ini
[distutils]
index-servers =
    pypi
    testpypi

[pypi]
username = __token__
password = pypi-YOUR-TOKEN-HERE

[testpypi]
username = __token__
password = pypi-YOUR-TEST-TOKEN-HERE
repository = https://test.pypi.org/legacy/
```

5. **Clean Git State**: Ensure your working directory is clean and you're on the main branch

### Release Workflow

1. **Run Quality Checks**:
   ```bash
   make check
   ```

2. **Update Version**:
   ```bash
   make version-bump-patch  # or minor/major
   ```

3. **Build and Verify**:
   ```bash
   make build-check
   ```

4. **Test Release (Optional)**:
   ```bash
   make release-test
   ```

5. **Production Release**:
   ```bash
   make release
   ```

6. **Git Tag and Push**:
   ```bash
   git add -A
   git commit -m "chore: release v$(make version-show 2>&1 | grep "Current version" | cut -d: -f2 | xargs)"
   git tag -a v$(make version-show 2>&1 | grep "Current version" | cut -d: -f2 | xargs) -m "Release v$(make version-show 2>&1 | grep "Current version" | cut -d: -f2 | xargs)"
   git push origin main --tags
   ```

## Troubleshooting

### Authentication Errors

If you get authentication errors:
1. Verify your `.pypirc` file has the correct API tokens
2. Ensure tokens start with `pypi-`
3. Check that tokens have upload permissions

### Package Validation Errors

If `twine check` fails:
1. Run `make clean` to remove old artifacts
2. Ensure `README.md` is valid markdown
3. Check that all required fields are in `pyproject.toml`

### Version Already Exists

If PyPI reports the version already exists:
1. You cannot overwrite an existing version on PyPI
2. Bump the version again (even for a patch)
3. Delete local build artifacts: `make clean`

### TestPyPI Issues

TestPyPI may have missing dependencies. When testing installation:
```bash
pip install --index-url https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ {{cookiecutter.project_slug}}
```

The `--extra-index-url` ensures dependencies are pulled from production PyPI.

## Version Numbering Guidelines

Follow [Semantic Versioning](https://semver.org/):

- **MAJOR** (X.0.0): Incompatible API changes
  - Removing features
  - Changing function signatures
  - Major behavior changes

- **MINOR** (0.X.0): Backward-compatible functionality
  - New features
  - New configuration options
  - Deprecations (but not removals)

- **PATCH** (0.0.X): Backward-compatible bug fixes
  - Bug fixes
  - Performance improvements
  - Documentation updates

## Release Checklist

Use the built-in checklist command:

```bash
make release-check
```

This displays the current version and a checklist of items to verify:
- [ ] All tests passing (`make test`)
- [ ] Code formatted (`make format`)
- [ ] Type checks passing (`make type-check`)
- [ ] Version bumped appropriately
- [ ] CHANGELOG.md updated (if exists)
- [ ] Git working directory clean
- [ ] On correct branch (main/master)

## Emergency Rollback

If a critical issue is found after release:

1. **Do NOT delete the release from PyPI** (it's not allowed)
2. **Yank the release** (marks it as broken):
   ```bash
   pip install twine
   twine yank {{cookiecutter.project_slug}}==X.Y.Z
   ```
3. **Fix the issue** and release a new patch version
4. **Communicate** with users about the issue

## Additional Resources

- [Python Packaging User Guide](https://packaging.python.org/)
- [PyPI Help](https://pypi.org/help/)
- [Twine Documentation](https://twine.readthedocs.io/)
- [Semantic Versioning](https://semver.org/)
