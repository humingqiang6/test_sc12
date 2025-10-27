%% OTP Application Supervisor Tree
%% This module represents the main supervisor in an OTP application

-module(sup_tree_abc123).
-behaviour(supervisor).

%% API
-export([start_link/0]).

%% Supervisor callbacks
-export([init/1]).

%% Helper macro for declaring children of supervisor
-define(CHILD(I, Type), {I, {I, start_link, []}, permanent, 5000, Type, [I]}).

%% External API
start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

%% Supervisor callbacks
init([]) ->
    % Define child specifications for worker and supervisor processes
    ChildSpecs = [
        ?CHILD(my_worker, worker)
    ],
    
    % Set supervision strategy
    SupFlags = #{strategy => one_for_one,
                 intensity => 1000,
                 period => 3600},

    {ok, {SupFlags, ChildSpecs}}.