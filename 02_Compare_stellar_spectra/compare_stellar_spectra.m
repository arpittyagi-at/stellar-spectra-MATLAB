% Project - Compare Stellar Spectra
% Compares the spectra of 7 stars, identifies their Hydrogen-alpha (H-alpha)
% absorption lines, calculates radial velocity (km/s), and plots redshifted
% (moving away) vs. blueshifted (approaching) stars.
% Dataset: Built-in starData.mat (MATLAB Onramp)

load starData

% Generate wavelength vector from data dimensions
nObs = size(spectra, 1);
lambdaStart = 630.02;
lambdaDelta = 0.14;
lambdaEnd = lambdaStart + (nObs - 1) * lambdaDelta;
lambda = (lambdaStart:lambdaDelta:lambdaEnd);

% Find H-alpha minimum, redshift (z), and radial velocity (km/s) for all stars
[sHa, idx] = min(spectra);
lambdaHa = lambda(idx);
z = lambdaHa / 656.28 - 1;
speed = z * 299792.458; % Speed of light in km/s

% Plot spectra: dashed for blueshifted (<= 0), thick solid for redshifted (> 0)
numStars = size(spectra, 2);
figure;
hold on
for v = 1:numStars
    s = spectra(:, v);
    if speed(v) <= 0
        plot(lambda, s, '--', LineWidth=1.2)
    else
        plot(lambda, s, LineWidth=2.5)
    end
end
hold off

% Format plot for README / presentation
title('Comparison of Stellar Spectra (H-\alpha Shift)')
xlabel('Wavelength (nm)')
ylabel('Intensity')
legend(starnames, Location='best')
xlim([630 680])
grid on

% Print speed summary and redshifted stars
disp('Radial velocity of each star (km/s):')
for v = 1:numStars
    fprintf('%s: %.2f km/s\n', starnames(v), speed(v))
end

movaway = starnames(speed > 0);
disp('Stars moving away from Earth (redshifted):')
disp(movaway)