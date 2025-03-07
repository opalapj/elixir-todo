defmodule Todo.Server do
  @moduledoc """
  A module that keeps to-do list in the private state.

  A to-do server process is used to manage one to-do list for a long time.
  You start the server and then use its pid to manipulate the data. In contrast
  to the pure functional approach, you don’t need to take the result of
  a modification as todo_list variable and feed it as an argument to the next
  operation:

      todo_list = Todo.List.new() |>
      Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Dentist"}) |>
      Todo.List.add_entry(%{date: {2025, 01, 23}, subject: "Shopping"}) |>
      Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Movies"})

      Todo.List.entries(todo_list, {2025, 01, 21})

  Instead, you constantly use the same todo_server variable to manipulate
  the to-do list:

      {:ok, todo_server} = Todo.Server.start()
      Todo.Server.add_entry(todo_server, %{date: {2025, 01, 21}, subject: "Dentist"})
      Todo.Server.add_entry(todo_server, %{date: {2025, 01, 23}, subject: "Shopping"})
      Todo.Server.add_entry(todo_server, %{date: {2025, 01, 21}, subject: "Movies"})

      Todo.Server.entries(todo_server, {2025, 01, 21})
  """

  use GenServer, restart: :temporary

  # Client API.

  @doc """
  Starts a GenServer process which stores to-do list as process's state.

  Executes `Todo.List.new/1` during the creation of a new process.
  """
  @spec start_link(String.t()) :: {:ok, pid}
  def start_link(todo_list_name) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    # GenServer.start(module, init_arg, options \\ [])
    r = GenServer.start_link(__MODULE__, todo_list_name, name: via_tuple(todo_list_name))
    # GenServer.start returns {:ok, pid}, where pid is the PID of the server.
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @doc """
  Executes `Todo.List.add_entry/2` as cast request.
  """
  @spec add_entry(pid, Todo.List.entry()) :: :ok
  def add_entry(todo_server, new_entry) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    # GenServer.cast(server, request)
    r = GenServer.cast(todo_server, {:add_entry, new_entry})
    # GenServer.cast always returns :ok regardless of whether the destination
    # server (or node) exists.
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @doc """
  Executes `Todo.List.entries/2` as call request.
  """
  @spec entries(pid, Todo.List.date()) :: [Todo.List.entry()]
  def entries(todo_server, date) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    # GenServer.call(server, request, timeout \\ 5000)
    r = GenServer.call(todo_server, {:entries, date})
    # GenServer.call returns (forwards from handle_call callback) reply.
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  # GenServer callbacks.

  @doc """
  Implementing `GenServer.init/1` callback.

  Invoked when the server is started. start_link/3 or start/3 will block
  until it returns.
  Returning {:ok, state} will cause start/3 to return {:ok, pid} and the
  process to enter its loop.

  Here: new to-do list is stored as process's state.
  """
  @impl GenServer
  def init(init_arg)

  def init(todo_list_name) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    # state = {todo_list_name, Todo.Database.get(todo_list_name) || Todo.List.new()}
    state = {todo_list_name, nil}
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    # {:ok, state}
    {:ok, state, {:continue, :init}}
  end

  @doc """
  Implementing `GenServer.handle_cast/2` callback.

  Returning {:noreply, new_state} continues the loop with new state.

  Here: new entry is added to to-do list (stored as process's state).
  """
  @impl GenServer
  def handle_cast(request, state)

  def handle_cast({:add_entry, new_entry}, {name, todo_list}) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    new_todo_list = Todo.List.add_entry(todo_list, new_entry)
    Todo.Database.store(name, new_todo_list)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:noreply, {name, new_todo_list}}
  end

  @doc """
  Implementing `GenServer.handle_call/3` callback.

  Returning {:reply, reply, new_state} sends the response reply to the caller
  and continues the loop with new state new_state.

  Here: to-do list (stored as process's state) is queried, without any modifications.
  """
  @impl GenServer
  def handle_call(request, from, state)

  def handle_call({:entries, date}, _, state = {_, todo_list}) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    reply = Todo.List.entries(todo_list, date)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:reply, reply, state}
  end

  @impl GenServer
  def handle_continue(:init, {todo_list_name, nil}) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    new_state = {todo_list_name, Todo.Database.get(todo_list_name) || Todo.List.new()}
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:noreply, new_state}
  end

  defp via_tuple(worker_id) do
    Todo.ProcessRegistry.via_tuple({__MODULE__, worker_id})
  end
end
