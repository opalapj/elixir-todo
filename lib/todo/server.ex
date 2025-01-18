defmodule Todo.Server do
  use GenServer

  # Client API.

  def start() do
    # GenServer.start(module, init_arg, options \\ [])
    GenServer.start(Todo.Server, nil)
  end

  def add_entry(todo_server, new_entry) do
    # GenServer.cast(server, request)
    GenServer.cast(todo_server, {:add_entry, new_entry})
  end

  def entries(todo_server, date) do
    # GenServer.call(server, request, timeout \\ 5000)
    GenServer.call(todo_server, {:entries, date})
  end

  # Server callbacks.

  @impl GenServer
  def init(init_arg)
  def init(_) do
    # Invoked when the server is started. start_link/3 or start/3 will block
    # until it returns.
    # Returning {:ok, state} will cause start/3 to return {:ok, pid} and the
    # process to enter its loop.
    init_state = Todo.List.new()
    {:ok, init_state}
  end

  @impl GenServer
  def handle_cast(request, state)
  def handle_cast({:add_entry, new_entry}, todo_list) do
    # Returning {:noreply, new_state} continues the loop with new state.
    new_state = Todo.List.add_entry(todo_list, new_entry)
    {:noreply, new_state}
  end

  @impl GenServer
  def handle_call(request, from, state)
  def handle_call({:entries, date}, _, todo_list) do
    # Returning {:reply, reply, new_state} sends the response reply to the
    # caller and continues the loop with new state new_state.
    reply = Todo.List.entries(todo_list, date)
    new_state = todo_list
    {:reply, reply, new_state}
  end
end
