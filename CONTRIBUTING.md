# Contributing to EstahbanCity

Contributions to **EstahbanCity** are welcome. Please keep changes focused, clean, and consistent with the project structure.

## How to Contribute
1. Fork the repository and create a new branch from `main` (`git checkout -b feat/your-feature`).
2. Follow the feature-first structure under `lib/features/<feature_name>/` (`models/`, `pages/`, `services/`) and shared helpers under `lib/core/`.
3. Run static analysis and tests before opening a Pull Request:
   ```bash
   flutter analyze
   flutter test