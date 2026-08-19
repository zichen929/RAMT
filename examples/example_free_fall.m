clear;
clc;

startup;

robot = ramt.model.createKukaIiwa14();

controller = ...
    ramt.controller.ZeroTorqueController();

dynamics = ...
    ramt.dynamics.FreeMotionDynamics( ...
        robot, controller);

simulator = ...
    ramt.simulation.Ode45Simulator();

q0 = robot.homeConfiguration();
qd0 = zeros(robot.NumJoints,1);

x0 = [q0; qd0];

result = simulator.run( ...
    dynamics, ...
    [0 0.5], ...
    x0);

figure;

tiledlayout(2,1);

nexttile;
plot(result.t,result.q);
xlabel("Time [s]");
ylabel("q [rad]");
grid on;

nexttile;
plot(result.t,result.qd);
xlabel("Time [s]");
ylabel("dq/dt [rad/s]");
grid on;