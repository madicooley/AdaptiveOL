function gen_burgers_hier_3L(numSamples, outputFile)
%GEN_BURGERS_HIER_3L Generate the full-field Burgers benchmark in Section 7.6.

if nargin < 1
    numSamples = 1200;
end
if nargin < 2
    outputFile = 'burgers_full_field_neg1_to_1.mat';
end
validateattributes(numSamples, {'numeric'}, {'scalar', 'finite', 'integer', 'positive'});
if isempty(which('chebfun')) || isempty(which('spin'))
    error('gen_burgers_hier_3L:MissingChebfun', 'Add Chebfun to the MATLAB path before running this generator.');
end
if isfile(outputFile)
    error('gen_burgers_hier_3L:FileExists', 'Output already exists: %s', outputFile);
end

% Use the seed from the archived generator without changing the caller's RNG.
previousRng = rng;
restoreRng = onCleanup(@() rng(previousRng));
rng(0, 'twister');

visc = 1e-3;
xmin = -1;
xmax = 1;
numPoints = 256;
x = trigpts(numPoints, [xmin, xmax]).';
tspan = linspace(0, 1, 101);
numTimes = numel(tspan);

accepted_count = 0;
save(outputFile, 'x', 'tspan', 'visc', 'xmin', 'xmax', 'accepted_count', '-v7.3');
dataset = matfile(outputFile, 'Writable', true);
% Extend the arrays on disk without allocating the full dataset in memory.
dataset.ic(numSamples, numPoints) = 0;
dataset.output(numSamples, numTimes, numPoints) = 0;
dataset.k_levels(numSamples, 3) = 0;

for sample = 1:numSamples
    [initialCondition, frequencies] = draw_initial_condition();
    init = chebfun(initialCondition, [xmin, xmax], 'trig');
    snapshots = burgers_chebfun(init, tspan, numPoints, visc, xmin, xmax);
    field = zeros(numTimes, numPoints);
    for timeIndex = 1:numTimes
        field(timeIndex, :) = snapshots{timeIndex}(x);
    end
    if any(~isfinite(field(:)))
        error('gen_burgers_hier_3L:NonfiniteSolution', 'Nonfinite solution for sample %d.', sample);
    end

    dataset.ic(sample, :) = field(1, :);
    dataset.output(sample, :, :) = reshape(field, 1, numTimes, numPoints);
    dataset.k_levels(sample, :) = frequencies;
    dataset.accepted_count = sample;

    if mod(sample, 25) == 0 || sample == numSamples
        fprintf('Saved %d of %d samples to %s\n', sample, numSamples, outputFile);
    end
end
end

function [initialCondition, frequencies] = draw_initial_condition()
% smooth low-frequency global background
a1 = 0.05 + 0.07*rand;
a2 = 0.02 + 0.05*rand;
a3 = 0.01 + 0.03*rand;

p1 = 2*pi*rand;
p2 = 2*pi*rand;
p3 = 2*pi*rand;

background = @(x) ...
    a1*sin(2*pi*x + p1) + ...
    a2*cos(4*pi*x + p2) + ...
    a3*sin(6*pi*x + p3);

% -------------------------------------------------
% nested 3-level localized oscillatory hierarchy
% -------------------------------------------------

% broad packet
c1 = rand;
w1 = 0.14 + 0.08*rand;
b1 = 0.08 + 0.06*rand;
k1 = randi([1, 3]);
ph1 = 2*pi*rand;

% medium packet, nested near broad packet
c2 = mod(c1 + 0.03*randn, 1.0);
w2 = 0.045 + 0.025*rand;
b2 = sign(rand - 0.5) * (0.04 + 0.05*rand);
k2 = randi([4, 8]);
ph2 = 2*pi*rand;

% fine packet, nested near medium packet
c3 = mod(c2 + 0.010*randn, 1.0);
w3 = 0.010 + 0.015*rand;
b3 = sign(rand - 0.5) * (0.02 + 0.04*rand);
k3 = randi([10, 20]);
ph3 = 2*pi*rand;


initialCondition = @(x) background(x) ...
    + b1 * packet(x, c1, w1, k1, ph1) ...
    + b2 * packet(x, c2, w2, k2, ph2) ...
    + b3 * packet(x, c3, w3, k3, ph3);
frequencies = [k1, k2, k3];
end

function values = packet(x, center, width, frequency, phase)
envelope = exp(-sin(pi * (x - center)).^2 / width^2);
values = envelope .* sin(2 * pi * frequency * x + phase);
end
