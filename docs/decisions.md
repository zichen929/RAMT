# Architecture Decisions

This file is meant to be a place where architectural decisions are recorded and discussed.

Note that the following content is a template and does not contain any actual decisions. They should be replaced with actual decisions made after the project starts and progresses.

## ADR-001: Numerical ODE simulation

Decision:
Use explicit MATLAB ODE solvers rather than Simscape Multibody.

Reason:
The research requires direct access to manipulator dynamics and controller
evaluation.

## ADR-002: Core toolbox independent of Robotics System Toolbox

Decision:
Core dynamics implementation does not depend on rigidBodyTree.

Robotics System Toolbox may be used for validation.

Reason:
We want independent numerical dynamics implementations while retaining an
authoritative regression oracle.

## ADR-003: Contact separated from robot model

Environment/contact models generate external wrenches.

Robot dynamics convert the wrench to generalized force using J^T F.