-module(sequence_generator).
-export([generate_and_save/0]).

generate_and_save() ->
    % Generate a sequence using list comprehension (LC)
    Sequence = [X * 2 || X <- lists:seq(1, 10)],
    
    % Generate a random filename
    RandomName = generate_random_filename(),
    
    % Convert the sequence to a string for writing to file
    Content = io_lib:format("~p~n", [Sequence]),
    
    % Write the sequence to the file
    ok = file:write_file(RandomName, Content),
    io:format("Sequence ~p saved to file: ~s~n", [Sequence, RandomName]).

% Function to generate a random filename
generate_random_filename() ->
    % Get current timestamp for uniqueness
    {MegaSecs, Secs, MicroSecs} = os:timestamp(),
    Timestamp = integer_to_list(MegaSecs) ++ integer_to_list(Secs) ++ integer_to_list(MicroSecs),
    
    % Generate a random number
    RandomNum = integer_to_list(random:uniform(10000)),
    
    % Combine to create a unique filename
    "sequence_" ++ Timestamp ++ "_" ++ RandomNum ++ ".txt".