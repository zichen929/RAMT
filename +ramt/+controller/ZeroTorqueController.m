classdef ZeroTorqueController < ramt.controller.Controller

    methods
        function tau = compute(~, ~, q, ~, ~)
            tau = zeros(size(q));
        end
    end
end