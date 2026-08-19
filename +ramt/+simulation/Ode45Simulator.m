classdef Ode45Simulator < handle

    properties
        RelTol = 1e-6
        AbsTol = 1e-8
        MaxStep = 0.01
    end

    methods
        function result = run(obj, dynamics, tspan, x0)

            x0 = x0(:);

            options = odeset( ...
                "RelTol", obj.RelTol, ...
                "AbsTol", obj.AbsTol, ...
                "MaxStep", obj.MaxStep);

            rhs = @(t,x) dynamics.derivative(t,x);

            [t,x] = ode45( ...
                rhs, ...
                tspan, ...
                x0, ...
                options);

            n = dynamics.Model.NumJoints;

            result.t = t;
            result.x = x;

            result.q  = x(:,1:n);
            result.qd = x(:,n+1:2*n);
        end
    end
end