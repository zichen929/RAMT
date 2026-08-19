classdef RigidBodyTreeModel < handle

    properties (SetAccess = private)
        Tree
        NumJoints
    end

    methods
        function obj = RigidBodyTreeModel(tree)

            tree.DataFormat = "column";

            obj.Tree = tree;
            obj.NumJoints = numel(homeConfiguration(tree));
        end

        function q = homeConfiguration(obj)
            q = homeConfiguration(obj.Tree);
            q = q(:);
        end

        function q = randomConfiguration(obj)
            q = randomConfiguration(obj.Tree);
            q = q(:);
        end

        function M = massMatrix(obj, q)
            M = massMatrix(obj.Tree, q);
        end

        function c = velocityProduct(obj, q, qd)
            c = velocityProduct(obj.Tree, q, qd);
        end

        function g = gravityTorque(obj, q)
            g = gravityTorque(obj.Tree, q);
        end

        function qdd = forwardDynamics(obj, q, qd, tau, fext)

            if nargin < 5 || isempty(fext)
                qdd = forwardDynamics( ...
                    obj.Tree, q, qd, tau);
            else
                qdd = forwardDynamics( ...
                    obj.Tree, q, qd, tau, fext);
            end
        end
    end
end