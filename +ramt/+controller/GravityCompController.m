classdef GravityCompController < ramt.controller.Controller

    methods
        function tau = compute(~, ~, q, ~, robot)

            tau = robot.gravityTorque(q);
        end
    end
end