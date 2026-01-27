% Generate time vector
t = linspace(0, 2*pi, 1000);

% Generate sine wave
y = sin(t);

% Create plot
figure;
plot(t, y, 'LineWidth', 2);
grid on;
xlabel('Time (radians)');
ylabel('Amplitude');
title('Sine Wave Plot');
ylim([-1.5, 1.5]);

% Save the figure as an image (optional)
output_filename = ['sine_wave_', num2str(rand()), '.png'];
saveas(gcf, output_filename);
fprintf('Plot saved to: %s\n', output_filename);

% Display completion message
disp('Sine wave plot generated successfully!');