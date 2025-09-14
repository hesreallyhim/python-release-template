# {{cookiecutter.project_name}}

[![PyPI version](https://badge.fury.io/py/{{cookiecutter.project_slug}}.svg)](https://pypi.org/project/{{cookiecutter.project_slug}}/)
[![Python versions](https://img.shields.io/pypi/pyversions/{{cookiecutter.project_slug}}.svg)](https://pypi.org/project/{{cookiecutter.project_slug}}/)
[![License: {{cookiecutter.license}}](https://img.shields.io/badge/License-{{cookiecutter.license}}-blue.svg)](LICENSE)

{{cookiecutter.project_description}}

## Installation

```bash
pip install {{cookiecutter.project_slug}}
```

## Usage

```python
import {{cookiecutter.package_name}}
```

## Development

To set up the development environment:

```bash
# Clone the repository
git clone https://github.com/{{cookiecutter.github_username}}/{{cookiecutter.project_slug}}.git
cd {{cookiecutter.project_slug}}

# Create virtual environment and install dependencies
make install-dev
```

### Available Commands

```bash
make help         # Show all available commands
make format       # Format code with black and ruff
make lint         # Run linting checks
make type-check   # Run type checking with mypy
make test         # Run tests with pytest
make test-cov     # Run tests with coverage report
make check        # Run all quality checks (lint, type-check, test)
make build        # Build distribution packages
make clean        # Clean up build artifacts
```

For the full list of commands, run `make help`.

## Testing

```bash
# Run tests
make test

# Run tests with coverage
make test-cov

# Run all quality checks
make check
```

## License

This project is licensed under the {{cookiecutter.license}} License - see the [LICENSE](LICENSE) file for details.

## Contributing

Please read [CONTRIBUTING.md](CONTRIBUTING.md) for details on our code of conduct and the process for submitting pull requests.

## Author

- **{{cookiecutter.author_name}}** - <{{cookiecutter.author_email}}>