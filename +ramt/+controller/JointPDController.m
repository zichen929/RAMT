classdef JointPDController < ramt.controller.Controller

    properties
        Kp
        Kd

        qRef
        qdRef

        UseGravityCompensation = true
    end

    methods
        function obj = JointPDController( ...
                Kp, Kd, qRef, qdRef)

            obj.Kp = Kp;
            obj.Kd = Kd;

            obj.qRef = qRef(:);
            obj.qdRef = qdRef(:);
        end

        function tau = compute( ...
                obj, ~, q, qd, robot)

            e  = obj.qRef  - q;
            ed = obj.qdRef - qd;

            tau = ...
                obj.Kp * e + ...
                obj.Kd * ed;

            if obj.UseGravityCompensation
                tau = tau + ...
                    robot.gravityTorque(q);
            end
        end
    end
end