function gen_burgers_GRF_ICs(numSamples, outputFile, saveTrajectory)
%GEN_BURGERS_GRF_ICS Generate the periodic Burgers dataset in Section 7.5.
%   GEN_BURGERS_GRF_ICS() writes 1200 initial and final-time pairs.
%   GEN_BURGERS_GRF_ICS(N, FILE, true) also saves intermediate snapshots.

if nargin < 1
    numSamples = 1200;
end
if nargin < 2
    outputFile = 'burgers_chebfun_grf_0_to_1.mat';
end
if nargin < 3
    saveTrajectory = false;
end
validateattributes(numSamples, {'numeric'}, {'scalar', 'finite', 'integer', 'positive'});
validateattributes(saveTrajectory, {'logical'}, {'scalar'});
if isempty(which('chebfun')) || isempty(which('spin'))
    error('gen_burgers_GRF_ICs:MissingChebfun', 'Add Chebfun to the MATLAB path before running this generator.');
end

% Gaussian random field parameters and Burgers viscosity.
gamma = 2.5;
tau = 5;
sigma = 25;
visc = 1e-3;

xmin = 0;
xmax = 1;
numPoints = 8192;
x = linspace(xmin, xmax, numPoints);
tspan = linspace(0, 1, 500);
dt = tspan(2) - tspan(1);

pde = spinop([xmin, xmax], tspan);
pde.lin = @(u) visc * diff(u, 2);
pde.nonlin = @(u) -0.5 * diff(u.^2);

ic = zeros(numSamples, numPoints);
if saveTrajectory
    output = zeros(numSamples, numel(tspan), numPoints);
else
    output = zeros(numSamples, numPoints);
end

for sample = 1:numSamples
    u0 = GRF1(numPoints / 2, 0, gamma, tau, sigma, 'periodic');
    pde.init = u0;
    snapshots = spin(pde, numPoints, dt, 'plot', 'off');

    % Evaluate inputs and targets on the same stored grid.
    ic(sample, :) = u0(x);
    if saveTrajectory
        for timeIndex = 1:numel(tspan)
            output(sample, timeIndex, :) = snapshots{timeIndex}(x);
        end
    else
        output(sample, :) = snapshots{end}(x);
    end

    fprintf('Generated sample %d of %d\n', sample, numSamples);
end

save(outputFile, 'ic', 'output', 'tspan', 'x', 'visc', 'xmin', 'xmax', ...
    'gamma', 'tau', 'sigma', '-v7');
end
