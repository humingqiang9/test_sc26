% MATLAB script to plot multiple lines and save with random filename
x = linspace(0, 10, 100);

% Generate multiple y values for different lines
y1 = sin(x);
y2 = cos(x);
y3 = tan(x/2);
y4 = x * 0.5;

% Create the plot with multiple lines
figure;
plot(x, y1, 'LineWidth', 2); 
hold on;
plot(x, y2, 'LineWidth', 2);
plot(x, y3, 'LineWidth', 2);
plot(x, y4, 'LineWidth', 2);

% Add labels and title
xlabel('X values');
ylabel('Y values');
title('Multiple Lines Plot');
legend('sin(x)', 'cos(x)', 'tan(x/2)', '0.5x');
grid on;

% Generate a random filename
random_filename = [char(randi([65,122],1,10)) '.png'];

% Save the plot
saveas(gcf, random_filename);
fprintf('Plot saved as %s\n', random_filename);