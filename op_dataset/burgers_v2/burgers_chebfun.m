function u = burgers_chebfun(init, tspan, s, visc, xmin, xmax)
S = spinop([xmin, xmax], tspan);
dt = tspan(2) - tspan(1);
S.lin = @(u) + visc*diff(u,2);
S.nonlin = @(u) - 0.5*diff(u.^2);
S.init = init;
u = spin(S,s,dt,'plot','off'); 
