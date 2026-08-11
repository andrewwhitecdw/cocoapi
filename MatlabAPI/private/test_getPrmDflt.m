function test_getPrmDflt()
% Regression test for getPrmDflt ignoring unknown parameters with checkExtra=0.
dfs = {'x', 0, 'y', 0, 'z', 0};
prm = struct('x', 1, 'extra', 99);

out = getPrmDflt(prm, dfs);

assert(out.x == 1);
assert(out.y == 0);
assert(out.z == 0);
assert(~isfield(out, 'extra'), 'Unknown parameter should be ignored');

fprintf('test_getPrmDflt passed\n');
end
