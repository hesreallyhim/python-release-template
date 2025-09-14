# Contributing to Python Release Template

Thank you for your interest in contributing to this template! This template is designed to help the Python community create better release processes.

## How to Contribute

### Reporting Issues

- Check if the issue already exists
- Provide clear description and steps to reproduce
- Include relevant configuration and error messages

### Suggesting Enhancements

- Open an issue describing the enhancement
- Explain the use case and benefits
- Provide examples if possible

### Pull Requests

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes
4. Run tests: `make check`
5. Commit with clear message (`git commit -m 'Add amazing feature'`)
6. Push to your fork (`git push origin feature/amazing-feature`)
7. Open a Pull Request

## Development Setup

```bash
# Clone your fork
git clone https://github.com/your-username/python-release-template.git
cd python-release-template

# Create virtual environment
make venv

# Install development dependencies
make install-dev

# Run tests
make test
```

## Testing Your Changes

Before submitting:

```bash
# Run all quality checks
make check

# Test the template works
cookiecutter . --no-input
cd my-python-project
make release-doctor
```

## Code of Conduct

- Be respectful and inclusive
- Welcome newcomers and help them get started
- Focus on what is best for the community
- Show empathy towards other community members

## Questions?

Feel free to open an issue for any questions about contributing!
