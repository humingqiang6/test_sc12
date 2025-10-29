-module(my_app_supervisor_12345).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% ===================================================================
%% API functions
%% ===================================================================
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% ===================================================================
%% Supervisor callbacks
%% ===================================================================
init([]) ->
    % Define child processes
    ChildSpecs = [
        % Example child processes - replace with actual modules
        ?CHILD(my_worker_1, worker),
        ?CHILD(my_worker_2, worker),
        ?CHILD(my_gen_server_1, worker),
        ?CHILD(my_supervisor_1, supervisor)
    ],
    % Set supervision strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1,
                 period => 5},
    
    {ok, {SupFlags, ChildSpecs}}.