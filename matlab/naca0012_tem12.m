SA12: Morphed NACA0012 airfoil - MATLAB code (1 m
chord)
Morphing angle 12° | chord 1 m | morph start 0.35c | shape exponent n = 3 | 40 points per surface. Trailing edge at x
= 1.000 m, y = -0.1382 m. Copy the code below into a MATLAB script and run it.
%% Morphed NACA0012 airfoil (Single Corrugated Variable Camber, SCVC)
% Based on Fig. 3 of Dhileep et al., "Numerical Study of Camber Morphing
% in NACA0012 Airfoil". Change A_deg to get SA2, SA4, ... SA12 (any angle).
%
% Morphing angle A = angle between the chord line and the straight line
% joining the start of morphing (0.35c) to the morphed trailing edge, so
% the trailing edge sits exactly at (1, -(1-xS)*tan(A)).
clear; clc; close all;
%% ---------------- Inputs ----------------
t = 0.12; % NACA0012 thickness ratio
xS = 0.35; % start of corrugation (x/c)
xE = 1.00; % trailing edge x/c
A_deg = 12; % morphing angle in degrees (12 -> SA12)
n_exp = 3; % camber-line shape exponent (3 = best match to Fig. 3;
 % 2 = smoother/straighter; try 2.5-3.5)
N = 40; % points per surface (paper: >= 40 control points)
chord_m = 1.0; % chord length in metres (1 m chord)
chord_mm = chord_m*1000; % same chord in mm (for CATIA / SolidWorks)
tag = sprintf('SA%d', A_deg); % used in legends and file names
% Optional: use your own digitised camber line (x/c, y/c, LE -> TE)
useCustomCamber = false;
xd = []; yd = [];
%% ---------------- Camber line ----------------
beta = linspace(0, pi, N).';
x = 0.5*(1 - cos(beta)); % cosine-spaced stations, 0..1
if ~useCustomCamber
 d = (xE - xS)*tand(A_deg); % trailing-edge drop
 xi = max(x - xS, 0)/(xE - xS); % 0 before xS, 1 at TE
 yc = -d*xi.^n_exp; % camber line
 dyc = -d*n_exp*xi.^(n_exp - 1)/(xE - xS); % slope dyc/dx
else
 yc = interp1(xd(:), yd(:), x, 'pchip');
 dyc = gradient(yc, x);
end
theta = atan(dyc); % local camber-line angle
%% ---------------- NACA0012 thickness distribution (closed TE) -------------
yt = 5*t*(0.2969*sqrt(x) - 0.1260*x - 0.3516*x.^2 + 0.2843*x.^3 - 0.1036*x.^4);
%% ---------------- Upper / lower surfaces ----------------
xu = x - yt.*sin(theta); yu = yc + yt.*cos(theta);
xl = x + yt.*sin(theta); yl = yc - yt.*cos(theta);
%% ---------------- Checks ----------------
A_check = atand(-yc(end)/(xE - xS));
fprintf('Trailing edge (x/c, y/c) = (%.4f, %.4f)\n', x(end), yc(end));
fprintf('Morphing angle check = %.3f deg (target %.1f)\n', A_check, A_deg);
%% ---------------- Figure 1: same layout as Fig. 3 of the paper ------------
figure('Color','w','Position',[80 80 1000 300]);
hold on; box on;
h2 = plot(xu, yu, 'k-', 'LineWidth', 1.2);
plot(xl, yl, 'k-', 'LineWidth', 1.2);
h3 = plot(x, yc, 'b-+', 'LineWidth', 1.0, 'MarkerSize', 4);
h1 = plot(xu, yu, 'o', 'MarkerSize', 3.5, 'MarkerEdgeColor',[0.5 0 0], ...
 'MarkerFaceColor',[0.9 0.25 0.25]);
plot(xl, yl, 'o', 'MarkerSize', 3.5, 'MarkerEdgeColor',[0.5 0 0], ...
 'MarkerFaceColor',[0.9 0.25 0.25]);
xlabel('x/c'); ylabel('y/c');
axis([0 1.2 min(-0.075, min(yl)-0.01) 0.075]);
set(gca,'XTick',0:0.2:1.2,'FontName','Times New Roman');
legend([h1 h2 h3], {'Thickness Distribution Equation','RBF Method','Camber line'}, ...
'Location','northeast');
title([tag ' morphed NACA0012']);
%% ---------------- Figure 2: true-scale comparison with baseline -----------
figure('Color','w'); hold on; box on;
x0 = linspace(0,1,300).';
y0 = 5*t*(0.2969*sqrt(x0) - 0.1260*x0 - 0.3516*x0.^2 + 0.2843*x0.^3 - 0.1036*x0.^4);
plot(x0, y0, '--', 'Color',[0.6 0.6 0.6]);
plot(x0, -y0, '--', 'Color',[0.6 0.6 0.6], 'HandleVisibility','off');
plot(xu, yu, 'k-', 'LineWidth', 1.3);
plot(xl, yl, 'k-', 'LineWidth', 1.3, 'HandleVisibility','off');
plot(x, yc, 'b-', 'LineWidth', 0.8);
axis equal; axis([0 1.05 min(-0.1, min(yl)-0.01) 0.1]); xlabel('x/c'); ylabel('y/c');
legend({'Baseline NACA0012',tag,'Camber line'}, 'Location','southwest');
%% ---------------- Figure 3: zoom on the aft region ----------------
figure('Color','w'); hold on; box on;
plot(xu, yu, 'k-o', 'MarkerSize', 3, 'MarkerFaceColor',[0.9 0.25 0.25]);
plot(xl, yl, 'k-o', 'MarkerSize', 3, 'MarkerFaceColor',[0.9 0.25 0.25]);
plot(x, yc, 'b-+');
axis equal; axis([0.55 1.02 min(yl)-0.01 0.06]); xlabel('x/c'); ylabel('y/c');
title('Aft region');
%% ---------------- Export coordinates ----------------
% Selig order: TE -> upper surface -> LE -> lower surface -> TE
X = [flipud(xu); xl(2:end)];
Y = [flipud(yu); yl(2:end)];
writematrix([X Y], [tag '_NACA0012_normalised.dat'], 'Delimiter', 'space');
% Scaled XYZ for the chosen chord: mm for CATIA / SolidWorks,
% metres for ANSYS Fluent / ICEM / Gmsh
writematrix([X Y zeros(size(X))]*chord_mm, [tag '_NACA0012_xyz_mm.txt'], ...
 'Delimiter', 'tab');
writematrix([X Y zeros(size(X))]*chord_m, [tag '_NACA0012_xyz_m.txt'], ...
 'Delimiter', 'tab');
fprintf('Saved: %s_NACA0012_normalised.dat, %s_NACA0012_xyz_mm.txt, %s_NACA0012_xyz_m.txt\n', tag, tag, tag);
%% ---------------- Print coordinates in the console (chord = chord_m) ------
fprintf('\n===== %s morphed NACA0012 (%g deg) : coordinates for chord = %.3f m =====\n', tag, A_deg, chord_m);
fprintf('All values in metres.\n\n');
fprintf('--- Upper surface, lower surface and camber line (m) ---\n');
fprintf('%4s %11s %11s %11s %11s %11s %11s\n', ...
 'No.','x_upper','y_upper','x_lower','y_lower','x_camber','y_camber');
fprintf('%4d %11.6f %11.6f %11.6f %11.6f %11.6f %11.6f\n', ...
 [(1:N).' xu*chord_m yu*chord_m xl*chord_m yl*chord_m x*chord_m yc*chord_m].');
fprintf('\n--- Airfoil contour, Selig order (TE -> upper -> LE -> lower -> TE), metres ---\n');
fprintf('%4s %11s %11s %11s\n', 'No.','x (m)','y (m)','z (m)');
fprintf('%4d %11.6f %11.6f %11.6f\n', ...
 [(1:numel(X)).' X*chord_m Y*chord_m zeros(size(X))].');
fprintf('\nTotal contour points: %d\n', numel(X));
fprintf('Trailing edge: x = %.6f m, y = %.6f m\n', x(end)*chord_m, yc(end)*chord_m);
