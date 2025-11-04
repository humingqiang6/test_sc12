function result = calculate_mean(arr)
    % CALCULATE_MEAN computes the mean of the input array
    % Input: arr - numeric array
    % Output: result - mean value of the array
    
    if isempty(arr)
        error('Input array cannot be empty');
    end
    
    result = mean(arr);
end