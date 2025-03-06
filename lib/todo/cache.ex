defmodule Todo.Cache do
  @moduledoc """
  A module to manage a state—essentially a key-value structure (elixir map) that
  maps to-do list names to to-do server pids.
  """

  use GenServer

  @doc """
  Starts a GenServer process which stores to-do lists (elixir map) as process's
  state.
  """
  @spec start_link() :: {:ok, pid}
  def start_link() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.start_link(__MODULE__, nil, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def child_spec(_) do
    %{
      id: __MODULE__,
      start: {__MODULE__, :start_link, []},
      type: :worker
    }
  end

  @doc """
  Retrieves a to-do server process (its pid) for a given name, optionally
  starting the process if it isn’t already running.
  """
  @spec server_process(todo_list_name :: String.t()) :: pid
  def server_process(todo_list_name) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.call(__MODULE__, {:server_process, todo_list_name})
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @impl GenServer
  def init(_) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:ok, %{}}
  end

  @impl GenServer
  def handle_call({:server_process, todo_list_name}, _, todo_servers) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    r =
      case Map.fetch(todo_servers, todo_list_name) do
        {:ok, todo_server} ->
          {:reply, todo_server, todo_servers}

        :error ->
          {:ok, new_server} = Todo.Server.start_link(todo_list_name)
          todo_servers = Map.put(todo_servers, todo_list_name, new_server)
          {:reply, new_server, todo_servers}
      end

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end
end
