clear; clc; close all

g   = 9.81;
mus = 0.4;                      
muk = 0.3;                      
theta = 5:5:85;
t = linspace(0, 3, 100);

figure; hold on
dist = zeros(size(theta));

for i = 1:length(theta)
    if mus*cosd(theta(i)) < sind(theta(i))   
        a = g*(sind(theta(i)) - muk*cosd(theta(i)));
    else
        a = 0;                                
    end
    d = 0.5*a*t.^2;
    dist(i) = d(end);
    plot(t, d, 'DisplayName', [num2str(theta(i)) char(176)])
end

critAngle = atand(mus);
xlabel('time (s)'); ylabel('distance along incline (m)')
legend('Location', 'eastoutside', 'NumColumns', 2)
grid on
title(sprintf('Sliding starts at %.1f%c (\\mu_s = %.2f, \\mu_k = %.2f)', ...
    critAngle, char(176), mus, muk))

a_ideal = g*(sind(theta(i)));
d_ideal = 0.5*a_ideal*t.^2;
plot(t, d_ideal, "r--", 'DisplayName', [num2str(theta(i)) char(176)])
