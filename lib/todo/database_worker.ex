defmodule Todo.DatabaseWorker do
  use GenServer

  def start(db_folder) do
    GenServer.start(__MODULE__, db_folder)
  end

  def store(worker_pid, key, data) do
    GenServer.cast(worker_pid, {:store, key, data})
  end

  @impl GenServer
  def init(db_folder) do
    {:ok, db_folder}
  end

  @impl GenServer
  def handle_cast({:store, key, data}, db_folder) do
    db_folder
    |> filepath(key)
    |> File.write(:erlang.term_to_binary(data))

    {:noreply, db_folder}
  end

  defp filepath(db_folder, key) do
    Path.join(db_folder, to_string(key))
  end
end
