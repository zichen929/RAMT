classdef FreeMotionDynamics < handle

    properties (SetAccess = private)
        Model
        Controller
    end

    methods
        function obj = FreeMotionDynamics(model, controller)

            obj.Model = model;
            obj.Controller = controller;
        end

        function dx = derivative(obj, t, x)

            n = obj.Model.NumJoints;

            q  = x(1:n);
            qd = x(n+1:2*n);

            tau = obj.Controller.compute( ...
                t, q, qd, obj.Model);

            qdd = obj.Model.forwardDynamics( ...
                q, qd, tau);

            dx = [qd; qdd];
        end
    end
end