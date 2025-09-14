---
name: Release Checklist
about: Checklist for creating a new release
title: 'Release v[VERSION]'
labels: release
assignees: ''
---

## Release Checklist for v[VERSION]

### Pre-Release
- [ ] All tests passing locally (`make test`)
- [ ] Code formatted (`make format`)
- [ ] Type checks passing (`make type-check`)
- [ ] Documentation updated if needed
- [ ] CHANGELOG.md updated with release notes
- [ ] Version number bumped (`make version-bump-[patch/minor/major]`)

### Release Validation
- [ ] Run `make release-doctor` - all checks pass
- [ ] Run `make release-dry-[patch/minor/major]` - review output
- [ ] Run `make gh-release-dry` - confirm no errors

### TestPyPI Release (Optional but Recommended)
- [ ] Run `make gh-release-test` to deploy to TestPyPI
- [ ] Test installation from TestPyPI:
  ```bash
  pip install -i https://test.pypi.org/simple/ --extra-index-url https://pypi.org/simple/ {{cookiecutter.project_slug}}
  ```
- [ ] Verify package works as expected

### Production Release
- [ ] Run `make release-[patch/minor/major]-safe`
- [ ] Verify GitHub Actions workflow completes successfully
- [ ] Check package on PyPI: https://pypi.org/project/{{cookiecutter.project_slug}}/
- [ ] Test installation from PyPI: `pip install {{cookiecutter.project_slug}}`

### Post-Release
- [ ] Verify documentation is updated
- [ ] Create announcement if needed
- [ ] Close this issue

## Notes
<!-- Add any additional notes or concerns here -->
