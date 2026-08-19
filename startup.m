root = fileparts(mfilename("fullpath"));

addpath(root);
addpath(fullfile(root, "examples"));
addpath(fullfile(root, "tests"));

fprintf("RAMT initialized from:\n%s\n", root);