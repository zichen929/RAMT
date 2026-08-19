classdef TestFreeMotion < matlab.unittest.TestCase

    methods (Test)

        function forwardDynamicsMatchesEquation(tc)

            robot = ...
                ramt.model.createKukaIiwa14();

            n = robot.NumJoints;

            q = robot.randomConfiguration();
            qd = 0.1*ones(n,1);
            tau = 0.2*ones(n,1);

            M = robot.massMatrix(q);
            c = robot.velocityProduct(q,qd);
            g = robot.gravityTorque(q);

            expected = ...
                M \ (tau-c-g);

            actual = ...
                robot.forwardDynamics(q,qd,tau);

            tc.verifyEqual( ...
                actual, ...
                expected, ...
                AbsTol=1e-9);
        end


        function gravityCompensationIsEquilibrium(tc)

            robot = ...
                ramt.model.createKukaIiwa14();

            q = robot.randomConfiguration();

            qd = ...
                zeros(robot.NumJoints,1);

            tau = ...
                robot.gravityTorque(q);

            qdd = ...
                robot.forwardDynamics(q,qd,tau);

            tc.verifyEqual( ...
                qdd, ...
                zeros(size(qdd)), ...
                AbsTol=1e-8);
        end
    end
end