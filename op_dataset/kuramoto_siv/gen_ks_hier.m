function gen_ks_hier(numSamples, outputFile)
%GEN_KS_HIER Generate the hierarchical Kuramoto-Sivashinsky benchmark (§7.7).

if nargin < 1
    numSamples = 1200;
end
if nargin < 2
    outputFile = 'ks_periodic_hierarchical3l_packets_generated.mat';
end
validateattributes(numSamples, {'numeric'}, {'scalar', 'finite', 'integer', 'positive'});
if isfile(outputFile)
    error('gen_ks_hier:FileExists', 'Output already exists: %s', outputFile);
end

rng_seed = 0;
previousRng = rng;
restoreRng = onCleanup(@() rng(previousRng));
rng(rng_seed, 'twister');

L = 32*pi;
T = 60;
Nx = 256;
Nt = 101;
dt = 0.05;
x = (0:Nx-1) * (L/Nx);
tspan = linspace(0, T, Nt);

accepted_count = 0;
save(outputFile, 'x', 'tspan', 'L', 'T', 'dt', 'rng_seed', 'accepted_count', '-v7.3');
dataset = matfile(outputFile, 'Writable', true);
dataset.ic(numSamples, Nx) = 0;
dataset.output(numSamples, Nt, Nx) = 0;
dataset.k_levels(numSamples, 3) = 0;
dataset.centers(numSamples, 3) = 0;
dataset.widths(numSamples, 3) = 0;
dataset.amps(numSamples, 3) = 0;

for sample = 1:numSamples
    [u0, meta] = make_hierarchical_ic(x, L);
    field = solve_ks_etdrk4(u0, L, T, dt, tspan);
    if any(~isfinite(field(:)))
        error('gen_ks_hier:NonfiniteSolution', 'Nonfinite solution for sample %d.', sample);
    end

    dataset.ic(sample, :) = u0;
    dataset.output(sample, :, :) = reshape(field, 1, Nt, Nx);
    dataset.k_levels(sample, :) = meta.k_levels;
    dataset.centers(sample, :) = meta.centers;
    dataset.widths(sample, :) = meta.widths;
    dataset.amps(sample, :) = meta.amps;
    dataset.accepted_count = sample;

    if mod(sample, 25) == 0 || sample == numSamples
        fprintf('Saved %d of %d samples to %s\n', sample, numSamples, outputFile);
    end
end
end

function [u0, meta] = make_hierarchical_ic(x, L)
  % periodic localized oscillatory packets with 3 nested levels

  % map x to [0,1) for cleaner packet parameterization
  x_unit = x / L;

  bump = @(xx,c,w) exp(-(sin(pi*(xx-c)).^2) / (w^2));
  packet = @(xx,c,w,k,phi) bump(xx,c,w) .* sin(2*pi*k*xx + phi);

  % smooth low-frequency global background
  a1 = 0.05 + 0.07*rand;
  a2 = 0.02 + 0.05*rand;
  a3 = 0.01 + 0.03*rand;

  p1 = 2*pi*rand;
  p2 = 2*pi*rand;
  p3 = 2*pi*rand;

  u_bg = ...
      a1*sin(2*pi*x_unit + p1) + ...
      a2*cos(4*pi*x_unit + p2) + ...
      a3*sin(6*pi*x_unit + p3);

  % broad packet
  c1 = rand;
  w1 = 0.14 + 0.08*rand;
  b1 = 0.08 + 0.06*rand;
  k1 = randi([1, 3]);
  ph1 = 2*pi*rand;

  % medium packet nested near broad packet
  c2 = mod(c1 + 0.03*randn, 1.0);
  w2 = 0.045 + 0.025*rand;
  b2 = sign(rand - 0.5) * (0.04 + 0.05*rand);
  k2 = randi([4, 8]);
  ph2 = 2*pi*rand;

  % fine packet nested near medium packet
  c3 = mod(c2 + 0.010*randn, 1.0);
  w3 = 0.010 + 0.015*rand;
  b3 = sign(rand - 0.5) * (0.02 + 0.04*rand);
  k3 = randi([10, 20]);
  ph3 = 2*pi*rand;

  u0 = u_bg ...
      + b1 * packet(x_unit, c1, w1, k1, ph1) ...
      + b2 * packet(x_unit, c2, w2, k2, ph2) ...
      + b3 * packet(x_unit, c3, w3, k3, ph3);

  meta.k_levels = [k1, k2, k3];
  meta.centers = [c1, c2, c3];
  meta.widths = [w1, w2, w3];
  meta.amps = [b1, b2, b3];
end


function U_save = solve_ks_etdrk4(u0, L, T, dt, tspan)
  % Solve KS:
  %   u_t + u u_x + u_xx + u_xxxx = 0
  % on periodic domain [0, L)
  %
  % ETDRK4 spectral method.
  %
  % Returns:
  %   U_save: (Nt, Nx)

  u0 = u0(:).';  % row vector
  Nx = numel(u0);
  Nt_save = numel(tspan);

  % Fourier wavenumbers for [0,L)
  k = [0:Nx/2-1 0 -Nx/2+1:-1] * (2*pi/L);
  Lhat = (k.^2 - k.^4);   % linear part in Fourier space

  % ETDRK4 coefficients
  E = exp(dt * Lhat);
  E2 = exp(dt * Lhat / 2);

  M = 16;
  r = exp(1i*pi*((1:M)-0.5)/M);
  LR = dt * Lhat(:) + r;
  Q  = dt * real(mean((exp(LR/2)-1)./LR, 2)).';
  f1 = dt * real(mean((-4 - LR + exp(LR).*(4 - 3*LR + LR.^2)) ./ (LR.^3), 2)).';
  f2 = dt * real(mean((2 + LR + exp(LR).*(-2 + LR)) ./ (LR.^3), 2)).';
  f3 = dt * real(mean((-4 - 3*LR - LR.^2 + exp(LR).*(4 - LR)) ./ (LR.^3), 2)).';

  % save indices
  nsteps = round(T / dt);
  save_steps = round(tspan / dt);
  if any(abs(save_steps * dt - tspan) > 1e-10)
      error('tspan entries must align with dt.');
  end

  U_save = zeros(Nt_save, Nx);
  U_save(1,:) = u0;

  v = fft(u0);
  save_ptr = 2;

  for n = 1:nsteps
      Nv = nonlinear_term(v, k);

      a = E2 .* v + Q .* Nv;
      Na = nonlinear_term(a, k);

      b = E2 .* v + Q .* Na;
      Nb = nonlinear_term(b, k);

      c = E2 .* a + Q .* (2*Nb - Nv);
      Nc = nonlinear_term(c, k);

      v = E .* v + f1 .* Nv + 2*f2 .* (Na + Nb) + f3 .* Nc;

      if save_ptr <= Nt_save && n == save_steps(save_ptr)
          u = real(ifft(v));
          U_save(save_ptr,:) = u;
          save_ptr = save_ptr + 1;
      end
  end
end


function Nv = nonlinear_term(v, k)
  % Nonlinear term for KS in Fourier space:
  %   -u u_x = -(1/2) (u^2)_x
  u = real(ifft(v));
  Nv = -0.5i * k .* fft(u.^2);
end
