defmodule Todo.Cache do
  @moduledoc """
  A module to manage a state—essentially a key-value structure (elixir map) that
  maps to-do list names to to-do server pids.
  """

  @doc """
  Starts a GenServer process which stores to-do lists (elixir map) as process's
  state.
  """
  @spec start_link() :: {:ok, pid}
  def start_link() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = DynamicSupervisor.start_link(strategy: :one_for_one, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  def child_spec(_) do
    Supervisor.child_spec(
      # DynamicSupervisor's child spec has type: :supervisor.
      DynamicSupervisor,
      id: __MODULE__,
      start: {__MODULE__, :start_link, []}
    )
  end

  @doc """
  Retrieves a to-do server process (its pid) for a given name, optionally
  starting the process if it isn’t already running.
  """
  @spec server_process(todo_list_name :: String.t()) :: pid
  def server_process(todo_list_name) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    r =
      case start_child(todo_list_name) do
        {:ok, pid} -> pid
        {:error, {:already_started, pid}} -> pid
      end

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  defp start_child(todo_list_name) do
    DynamicSupervisor.start_child(__MODULE__, {Todo.Server, todo_list_name})
  end
end
