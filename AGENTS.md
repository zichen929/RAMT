# AGENTS.md

## Project

This repository contains a MATLAB robot manipulator numerical simulation toolbox.

Read these files before making architectural changes:

1. docs/requirements.md
2. docs/theory.md
3. docs/architecture.md
4. docs/conventions.md

## MATLAB

Target MATLAB version: R2026a.

Prefer MATLAB language features supported by R2026a.

Do not introduce Simulink or Simscape dependencies unless explicitly requested.

## Architecture

Keep the following concerns separated:

- robot model
- kinematics
- dynamics
- controller
- contact/environment
- numerical integration
- logging
- visualization

Controllers must not directly modify simulator state.

Contact models must not contain numerical integration logic.

Visualization must not affect simulation results.

## Numerical rules

Never compute inv(M).

Use:

    qdd = M \ rhs

Check dimensions explicitly where appropriate.

Use SI units.

Angles are in radians.

## Testing

Every new public function or class should have appropriate tests.

After modifying MATLAB source code, run:

    matlab -batch "run('scripts/run_all_tests.m')"

Do not report the task complete if tests fail.

If a test exposes an implementation bug, fix the implementation rather than
weakening the test unless the test itself contradicts the documented model.

## Public API

Do not silently change public APIs.

If an API change is necessary:

1. explain why;
2. update architecture documentation;
3. update affected tests;
4. update examples.

## Documentation

Update documentation whenever behavior or architecture changes.

Use obsidian-compatible markdown syntax.

## Git

Keep changes scoped to the requested task.

Do not modify unrelated files.

Do not delete tests just to make the test suite pass.

## Engineering priority

Correctness > clarity > extensibility > performance.

Avoid premature optimization.