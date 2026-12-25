% Project - Stellar Motion
% Identifies the Hydrogen-alpha (H-alpha) line in a star's spectrum
% and calculates its redshift and radial velocity.
% Dataset: Built-in starData.mat (MATLAB Onramp)

load starData

nObs = size(spectra, 1);
lambdaStart = 630.02;
lambdaDelta = 0.14;

% Generate wavelength vector
lambdaEnd = lambdaStart + (nObs - 1) * lambdaDelta;
lambda = (lambdaStart:lambdaDelta:lambdaEnd);

% Select a star's spectrum (column 2)
s = spectra(:, 2);

% Find the H-alpha absorption minimum
[sHa, idx] = min(s);
lambdaHa = lambda(idx);

% Plot spectrum and mark the H-alpha line
figure;
plot(lambda, s, '.-')
hold on
plot(lambdaHa, sHa, 'rs', MarkerSize=8)
hold off

% Formatting the plot
title('Stellar Spectrum and H-\alpha Absorption Line')
xlabel('Wavelength (nm)')
ylabel('Intensity')
legend('Spectrum', 'H-\alpha minimum', Location='best')
grid on

% Calculate redshift (z) and radial velocity (km/s)
z = lambdaHa / 656.28 - 1;
speed = z * 299792.458;

fprintf('H-alpha wavelength: %.2f nm\n', lambdaHa)
fprintf('Redshift (z): %.4e\n', z)
fprintf('Speed: %.4f km/s\n', speed)