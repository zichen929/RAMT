classdef (Abstract) Controller < handle

    methods (Abstract)
        tau = compute(obj, t, q, qd, robot)
    end
end