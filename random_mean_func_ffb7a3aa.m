function result = calculateMean(data)
% This function calculates the mean of the input data
% Input: data - array or matrix of numbers
% Output: result - the mean value

if isempty(data)
    error('Input data cannot be empty');
end

result = mean(data(:)); % Calculate mean of all elements in the array/matrix
end