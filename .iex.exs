# IO.inspect(self(), label: "main pid")
#
# db_folder = "./database"


# Test Todo.DatabaseWorker.start
# {:ok, worker_server_0} = Todo.DatabaseWorker.start(db_folder)
# {:ok, worker_server_1} = Todo.DatabaseWorker.start(db_folder)
# {:ok, worker_server_2} = Todo.DatabaseWorker.start(db_folder)
#
# IO.inspect(worker_server_0, label: "worker_server_0 pid")
# IO.inspect(:sys.get_state(worker_server_0), label: "worker_server_0 state")
# IO.inspect(worker_server_1, label: "worker_server_1 pid")
# IO.inspect(:sys.get_state(worker_server_1), label: "worker_server_1 state")
# IO.inspect(worker_server_2, label: "worker_server_2 pid")
# IO.inspect(:sys.get_state(worker_server_2), label: "worker_server_2 state")


# Test Todo.DatabaseWorker.store
# File.rm_rf("./database")  # Remove database directory at first.
#
# Todo.Database.start()
#
# Todo.DatabaseWorker.store(worker_server_0, "sample_0", %{date: {2025, 01, 21}, subject: "Dentist"})
# Todo.DatabaseWorker.store(worker_server_1, "sample_1", %{date: {2025, 01, 23}, subject: "Shopping"})
# Todo.DatabaseWorker.store(worker_server_2, "sample_2", %{date: {2025, 01, 21}, subject: "Movies"})


# Test Todo.DatabaseWorker.get
# sample_0 = Todo.DatabaseWorker.get(worker_server_0, "sample_0")
# sample_1 = Todo.DatabaseWorker.get(worker_server_1, "sample_1")
# sample_2 = Todo.DatabaseWorker.get(worker_server_2, "sample_2")
#
# IO.inspect(sample_1, label: "sample_0")
# IO.inspect(sample_0, label: "sample_1")
# IO.inspect(sample_2, label: "sample_2")

{:ok, db_server} = Todo.Database.start()
IO.inspect(db_server, label: "db_server pid")
IO.inspect(:sys.get_state(db_server), label: "workers")

# Make Todo.Database.choose_worker function public before test.
workers_for_integers = for integer <- 1..10, into: %{} do
  worker = Todo.Database.choose_worker(integer)
  {integer, worker}
end
IO.inspect(workers_for_integers)
