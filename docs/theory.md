# Mathematical Model

## Manipulator dynamics

M(q) qdd + C(q,dq)dq + g(q) = tau + J(q)^T F_ext

Define

h(q,dq) = C(q,dq)dq + g(q).

Then

M(q) qdd = tau + J(q)^T F_ext - h(q,dq).

## State-space form

x = [q; dq]

xdot =
[
 dq
 M(q) \ (tau + J(q)^T F_ext - h(q,dq))
]

## Coordinate convention

World frame:
- x forward
- y left
- z upward

Joint angles:
- radians

Angular velocity:
- rad/s

Force:
- N

Torque:
- N*m