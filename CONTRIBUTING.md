# Insightly Project Contributing Guide

Thank you for contributing to Insightly! This document provides guidelines for making contributions.

## Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow

## How to Contribute

### 1. Reporting Issues

- **Bug Reports**: Use GitHub Issues with a clear title and detailed description
- **Feature Requests**: Describe the use case and expected behavior
- **Include**: Steps to reproduce, expected vs actual behavior, environment details

### 2. Making Code Changes

- Fork the repository
- Create a new branch: `git checkout -b feature/your-feature-name`
- Make your changes
- Write or update tests
- Ensure all tests pass
- Commit with clear messages

### 3. Submitting Pull Requests

- Push to your fork
- Open a PR with a clear description
- Link related issues
- Wait for reviews
- Address feedback
- Merge when approved

## Development Standards

### Smart Contracts (Move)
- Write clear, well-commented code
- Include inline documentation
- Add unit tests for all public functions
- Run `move fmt` before committing
- Verify `move test` passes

### Frontend (TypeScript/React)
- Follow React best practices
- Use TypeScript strictly (no `any`)
- Include JSDoc comments for complex functions
- Write Playwright E2E tests for key flows
- Run `npm run type-check` and `npm run lint`

### Documentation
- Keep README.md and docs updated
- Document API changes
- Include examples where helpful

## Commit Message Format

```
[TYPE] Short description (50 chars or less)

Longer description explaining the change (wrap at 72 chars).
Include why, not just what.

Closes #123
```

Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`

## Testing Requirements

- Unit tests for contracts: `move test`
- E2E tests for frontend: `npm run test`
- Type checking: `npm run type-check`
- Linting: `npm run lint`

All CI checks must pass before merge.

## License

By contributing, you agree that your contributions will be licensed under Apache 2.0.

---

Questions? Open an issue or ask in our [Discord community](https://discord.gg/YOUR_INVITE).
