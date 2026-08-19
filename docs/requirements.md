# Robot Arm Simulator Requirements

## Scope

Develop a MATLAB numerical simulation toolbox for fixed-base serial robot manipulators.

At this stage, the simulator shall use numerical integration of ordinary differential equations rather than Simscape Multibody.

## State

For an n-DOF serial robot manipulator,

x = [q; dq]

where

- q ∈ R^n: joint positions
- dq ∈ R^n: joint velocities

## Dynamics

The manipulator dynamics are

M(q) ddq + h(q,dq) = tau + tau_ext

where

tau_ext = J(q)' * F_ext.

Therefore

ddq = M(q)^(-1) [tau + tau_ext - h(q,dq)].

Direct matrix inversion should not be used in implementation.
Use MATLAB linear solves.

## Contact

First contact model:

delta = max(0, -phi(p))

F_n = k delta + d delta_dot

with unilateral constraint

F_n >= 0.

The first supported environment shall be a static plane.

## Simulation

Initial simulator:

- continuous-time controller evaluation
- ode45 integration
- configurable RelTol and AbsTol
- deterministic logging

## Validation

Every dynamics component must have unit tests.

Where possible, results shall be compared against MATLAB Robotics System
Toolbox.