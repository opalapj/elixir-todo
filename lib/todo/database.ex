defmodule Todo.Database do
  @moduledoc """
  A module to help storing data.

  Clients will provide a key and the corresponding data. The data will be stored
  in the file that bears the same name as the key.
  """

  use GenServer

  @database_dir "./database"

  @doc """
  Starts a GenServer process which makes database directory.
  """
  @spec start() :: {:ok, pid}
  def start() do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    r = GenServer.start_link(__MODULE__, nil, name: __MODULE__)
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  @doc """
  Stores data in database directory under specified key.
  """
  @spec store(String.t(), term) :: :ok
  def store(key, data) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    key
    |> choose_worker()
    |> Todo.DatabaseWorker.store(key, data)

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
  end

  @doc """
  Get data from database directory under specified key.
  """
  @spec get(String.t()) :: term
  def get(key) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")

    r =
      key
      |> choose_worker()
      |> Todo.DatabaseWorker.get(key)

    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    r
  end

  defp choose_worker(key) do
    GenServer.call(__MODULE__, {:choose_worker, key})
  end

  @impl GenServer
  def init(_) do
    IO.puts("Enter #{inspect({__MODULE__, __ENV__.function, self()})}")
    File.mkdir_p(@database_dir)
    state = start_workers()
    IO.puts("Exit #{inspect({__MODULE__, __ENV__.function, self()})}")
    {:ok, state}
  end

  @impl GenServer
  def handle_call({:choose_worker, key}, _, workers) do
    worker_key = :erlang.phash2(key, 3)
    {:reply, Map.get(workers, worker_key), workers}
  end

  defp start_workers() do
    for index <- 1..3, into: %{} do
      {:ok, pid} = Todo.DatabaseWorker.start(@database_dir)
      {index - 1, pid}
    end
  end
end
