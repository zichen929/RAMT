clear;
clc;

startup;

robot = ramt.model.createKukaIiwa14();

n = robot.NumJoints;

qRef = robot.homeConfiguration();
qdRef = zeros(n,1);

q0 = qRef;
q0(2) = q0(2) + 0.2;

Kp = 50 * eye(n);
Kd = 10 * eye(n);

controller = ...
    ramt.controller.JointPDController( ...
        Kp,Kd,qRef,qdRef);

dynamics = ...
    ramt.dynamics.FreeMotionDynamics( ...
        robot,controller);

simulator = ...
    ramt.simulation.Ode45Simulator();

result = simulator.run( ...
    dynamics,[0 3],[q0;zeros(n,1)]);