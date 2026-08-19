clear;
clc;

startup;

robot = ramt.model.createKukaIiwa14();

controller = ...
    ramt.controller.GravityCompController();

dynamics = ...
    ramt.dynamics.FreeMotionDynamics( ...
        robot, controller);

simulator = ...
    ramt.simulation.Ode45Simulator();

q0 = robot.randomConfiguration();
qd0 = zeros(robot.NumJoints,1);

result = simulator.run( ...
    dynamics,[0 2],[q0;qd0]);

maxPositionError = ...
    max(abs(result.q - q0.'),[],"all")

% should produce 0