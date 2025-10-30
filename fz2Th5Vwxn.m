% MATLAB script to plot a sine wave
% Randomly generated filename

% Define the x-axis values
x = linspace(0, 4*pi, 1000);

% Calculate the sine values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);

% Add title and labels
title('Sine Wave');
xlabel('x');
ylabel('sin(x)');

% Add grid for better visualization
grid on;

% Set axis limits for better view
xlim([0, 4*pi]);

% Add a subtitle showing the range
text(2*pi, -1.1, 'x ranges from 0 to 4\pi', 'HorizontalAlignment', 'center');