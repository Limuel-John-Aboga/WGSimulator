% Waveguide Simulator - Simplified MATLAB Script
% This code simulates electromagnetic fields in a rectangular waveguide

clear; close all; clc;

%% Default Parameters from App Designer

% Waveguide Dimensions (mm)
a = 86;  % X-band standard
b = 43;
z = 500;

% Waveguide Fill Material
Er = 2.2;  % Relative permittivity
Ur = 1;  % Relative permeability
Eo = 8.854e-12;  % Permittivity of free space
Uo = 4*pi*1e-7;  % Permeability of free space

% Plot Density
XDensity = 40;
YDensity = 20;
ZDensity = 40;

% Waveguide Operation
ModeM = 1;  % TE10 mode
ModeN = 1;
f = 2.45 * 1e+09;  % 10 GHz operational frequency
w = 2*pi*f;  % Angular frequency

% Mode Type: 'TE' or 'TM'
ModeType = 'TM';

% Cross section for plotting: 'x-y', 'y-z', or 'x-z'
CrossSection = 'x-z';

% Plot type: 'Quiver', 'Contour', 'Image'
PlotType = 'Quiver';

% Cross section position (for slicing)
z_position = 1;  % mm (for x-y plane)

%% Create Coordinate Grids

XScale = linspace(0, a/1000, XDensity);  % Convert to meters
YScale = linspace(0, b/1000, YDensity);
ZScale = linspace(0, z/1000, ZDensity);

[xx, yy, zz] = meshgrid(XScale, YScale, ZScale);

%% Calculate Waveguide Parameters

j = sqrt(-1);

% Cutoff wavenumber
kc = sqrt(((ModeM*pi/(a/1000))^2) + ((ModeN*pi/(b/1000))^2));

% Cutoff frequency (Hz)
fc = (1/(2*pi*sqrt(Er*Eo*Ur*Uo))) * kc;

% Wavenumber
k = w * sqrt(Ur*Uo*Er*Eo);

% Propagation constant
B = sqrt(k^2 - kc^2);

% Guide wavelength
Lg = (2*pi) / B;

% Phase velocity
vp = w / B;

% Intrinsic impedance
n = sqrt((Uo*Ur)/(Eo*Er));

% Wave impedance
if strcmp(ModeType, 'TE')
    wZ = (k*n) / B;
else
    wZ = (B*n) / k;
end

% Components for field calculation
Bx = (ModeM*pi) / (a/1000);
By = (ModeN*pi) / (b/1000);
%% Display Waveguide Parameters
fprintf('=== Waveguide Parameters ===\n');
fprintf('Dimensions: a = %.2f mm, b = %.2f mm\n', a, b);
fprintf('Mode: %s%d%d\n', ModeType, ModeM, ModeN);
fprintf('Operating Frequency: %.2f GHz\n', f/1e9);
fprintf('Cutoff Frequency: %.2f GHz\n', fc/1e9);
fprintf('Wavenumber k: %.2f rad/m\n', k);
fprintf('Cutoff Wavenumber kc: %.2f rad/m\n', kc);
fprintf('Propagation Constant β: %.2f rad/m\n', real(B));
fprintf('Guide Wavelength λg: %.4f m\n', Lg);
fprintf('Phase Velocity vp: %.4e m/s\n', vp);
fprintf('Wave Impedance: %.2f Ω\n', abs(wZ));

if f < fc
    fprintf('\nWARNING: Operating frequency is below cutoff!\n');
    fprintf('Wave will not propagate (evanescent mode).\n');
else
    fprintf('\nMode is propagating.\n');
end

%% Calculate Electric and Magnetic Fields

if strcmp(ModeType, 'TE')
    % TE Mode Fields
    Ex = ((j*w*Ur*Uo*ModeN*pi)/((b/1000)*kc^2)) .* ...
         cos((ModeM*pi*xx)/(a/1000)) .* ...
         sin((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Ey = ((-j*w*Ur*Uo*ModeM*pi)/((a/1000)*kc^2)) .* ...
         sin((ModeM*pi*xx)/(a/1000)) .* ...
         cos((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Ez = zeros(size(xx));
    
    Hx = ((j*B*ModeM*pi)/((a/1000)*kc^2)) .* ...
         sin((ModeM*pi*xx)/(a/1000)) .* ...
         cos((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Hy = ((j*B*ModeN*pi)/((b/1000)*kc^2)) .* ...
         cos((ModeM*pi*xx)/(a/1000)) .* ...
         sin((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Hz = cos((ModeM*pi*xx)/(a/1000)) .* ...
         cos((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
else
    % TM Mode Fields
    Ex = ((-j*B*ModeM*pi)/((a/1000)*kc^2)) .* ...
         cos((ModeM*pi*xx)/(a/1000)) .* ...
         sin((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Ey = ((-j*B*ModeN*pi)/((b/1000)*kc^2)) .* ...
         sin((ModeM*pi*xx)/(a/1000)) .* ...
         cos((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Ez = sin((ModeM*pi*xx)/(a/1000)) .* ...
         sin((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Hx = ((j*w*Eo*Er*ModeN*pi)/((b/1000)*kc^2)) .* ...
         sin((ModeM*pi*xx)/(a/1000)) .* ...
         cos((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Hy = ((-j*w*Eo*Er*ModeM*pi)/((a/1000)*kc^2)) .* ...
         cos((ModeM*pi*xx)/(a/1000)) .* ...
         sin((ModeN*pi*yy)/(b/1000)) .* ...
         exp(-j*B*zz);
    
    Hz = zeros(size(xx));
end

% Calculate field magnitudes
Emag = sqrt(real(Ex).^2 + real(Ey).^2 + real(Ez).^2);
Hmag = sqrt(real(Hx).^2 + real(Hy).^2 + real(Hz).^2);

%% Plot 3D Fields

figure('Position', [100 100 1200 800], 'Name', 'Waveguide Field Visualization');

subplot(2,2,1);
box on
quiver3(xx, zz, yy, real(Ex), real(Ez), real(Ey), 2);
xlabel('x (m)'); ylabel('z (m)'); zlabel('y (m)');
title('E-field (3D)');
grid on; axis tight;

subplot(2,2,2);
box on
quiver3(xx, zz, yy, real(Hx), real(Hz), real(Hy), 2, 'r');
xlabel('x (m)'); ylabel('z (m)'); zlabel('y (m)');
title('H-field (3D)');
grid on; axis tight;

%% Plot Cross-Sectional Views

% Find the slice index based on position
if strcmp(CrossSection, 'x-y')
    dz = (z_position/1000) - ZScale;
    [~, ind] = min(abs(dz));
    
    % Extract slice data
    Ex_slice = Ex(:,:,ind);
    Ey_slice = Ey(:,:,ind);
    Hx_slice = Hx(:,:,ind);
    Hy_slice = Hy(:,:,ind);
    Emag_slice = Emag(:,:,ind);
    Hmag_slice = Hmag(:,:,ind);
    
    x_data = XScale*1000;
    y_data = YScale*1000;
    x_label = 'x (mm)';
    y_label = 'y (mm)';
    
elseif strcmp(CrossSection, 'y-z')
    x_position = a/2;  % middle of x
    dx = x_position - (XScale*1000);
    [~, ind] = min(abs(dx));
    
    Ex_slice = squeeze(Ey(:,ind,:));
    Ey_slice = squeeze(Ez(:,ind,:));
    Hx_slice = squeeze(Hy(:,ind,:));
    Hy_slice = squeeze(Hz(:,ind,:));
    Emag_slice = squeeze(Emag(:,ind,:));
    Hmag_slice = squeeze(Hmag(:,ind,:));
    
    x_data = ZScale*1000;
    y_data = YScale*1000;
    x_label = 'z (mm)';
    y_label = 'y (mm)';
    
else  % x-z
    y_position = b/2;  % middle of y
    dy = y_position - (YScale*1000);
    [~, ind] = min(abs(dy));
    
    Ex_slice = squeeze(Ex(ind,:,:));
    Ey_slice = squeeze(Ez(ind,:,:));
    Hx_slice = squeeze(Hx(ind,:,:));
    Hy_slice = squeeze(Hz(ind,:,:));
    Emag_slice = squeeze(Emag(ind,:,:));
    Hmag_slice = squeeze(Hmag(ind,:,:));
    
    x_data = ZScale*1000;
    y_data = XScale*1000;
    x_label = 'z (mm)';
    y_label = 'x (mm)';
end

% Plot based on selected type
subplot(2,2,3);
if strcmp(PlotType, 'Quiver')
    quiver(x_data, y_data, real(Ex_slice), real(Ey_slice));
elseif strcmp(PlotType, 'Contour')
    contourf(x_data, y_data, real(Emag_slice), 20);
    colorbar;
elseif strcmp(PlotType, 'Image')
    imagesc(x_data, y_data, real(Emag_slice));
    colorbar;
end
xlabel(x_label); ylabel(y_label);
title(['E-field (', CrossSection, ' plane)']);
grid on; axis tight equal;

subplot(2,2,4);
if strcmp(PlotType, 'Quiver')
    quiver(x_data, y_data, real(Hx_slice), real(Hy_slice), 'r');
elseif strcmp(PlotType, 'Contour')
    contourf(x_data, y_data, real(Hmag_slice), 20);
    colorbar;
elseif strcmp(PlotType, 'Image')
    imagesc(x_data, y_data, real(Hmag_slice));
    colorbar;
end
xlabel(x_label); ylabel(y_label);
title(['H-field (', CrossSection, ' plane)']);
grid on; axis tight equal;

sgtitle(sprintf('Waveguide Simulator - %s%d%d Mode at %.1f GHz', ...
        ModeType, ModeM, ModeN, f/1e9));

fprintf('\nPlotting complete!\n');