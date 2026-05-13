# Contributing to Vibely

Thank you for your interest in contributing to Vibely! This document provides guidelines for contributing to the project.

## Getting Started

1. Fork the repository
2. Clone your fork: `git clone <your-fork>`
3. Create a feature branch: `git checkout -b feature/amazing-feature`
4. Set up the development environment as described in the README

## Development Guidelines

### Code Style

- Use TypeScript for all new code
- Follow the existing code structure
- Use ESLint and Prettier for formatting:
  ```bash
  npm run lint
  npm run format
  ```

### Frontend

- Component structure: Keep components in feature-based folders
- Use custom hooks for logic
- Use Zustand for state management
- Write tests for components and utilities

### Backend

- Use NestJS architecture patterns
- Implement DTOs for all endpoints
- Add unit tests for services
- Document API endpoints

### Commits

- Use clear, descriptive commit messages
- Follow: `type(scope): description`
  - `feat(auth): add login endpoint`
  - `fix(profile): resolve avatar upload issue`
  - `docs(api): update authentication section`

### Pull Requests

1. Ensure all tests pass: `npm run test`
2. Ensure code is formatted: `npm run format`
3. Ensure no linting errors: `npm run lint`
4. Write a clear PR description
5. Link related issues

## Testing

```bash
# Run tests
npm run test

# Run tests in watch mode
npm run test:watch

# Check coverage
npm run test:coverage
```

## Documentation

- Update README.md for user-facing changes
- Update API documentation for endpoint changes
- Add comments for complex logic
- Document new environment variables

## Code Review

- Be respectful and constructive
- Ask questions rather than making demands
- Provide context for suggestions
- Acknowledge good work

## Reporting Issues

When reporting issues, please include:
- Clear description of the problem
- Steps to reproduce
- Expected vs. actual behavior
- Environment details (OS, Node version, etc.)
- Relevant logs or screenshots

## Questions?

- Check existing documentation
- Review similar implementations
- Open a discussion issue
- Contact the development team

Thank you for contributing to Vibely!
