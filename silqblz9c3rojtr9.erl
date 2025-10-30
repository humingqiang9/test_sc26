%% Randomly named file containing OTP supervision tree
-module(silqblz9c3rojtr9).
-behaviour(supervisor).

%% API
-export([start_link/0, init/1]).

start_link() ->
    supervisor:start_link({local, ?MODULE}, ?MODULE, []).

init([]) ->
    %% Define child specifications for the supervision tree
    ChildSpecs = [
        #{id => my_worker,
          start => {my_worker, start_link, []},
          restart => permanent,
          shutdown => 5000,
          type => worker,
          modules => [my_worker]}
    ],
    %% Return supervisor flags and child specifications
    {ok, {{one_for_one, 5, 10}, ChildSpecs}}.