IO.inspect(self(), label: "main pid")

# Test Todo.DatabaseWorker.start
db_folder = "./database"
{:ok, worker_server_0} = Todo.DatabaseWorker.start(db_folder)
{:ok, worker_server_1} = Todo.DatabaseWorker.start(db_folder)
{:ok, worker_server_2} = Todo.DatabaseWorker.start(db_folder)

IO.inspect(worker_server_0, label: "worker_server_0 pid")
IO.inspect(:sys.get_state(worker_server_0), label: "worker_server_0 state")
IO.inspect(worker_server_1, label: "worker_server_1 pid")
IO.inspect(:sys.get_state(worker_server_1), label: "worker_server_1 state")
IO.inspect(worker_server_2, label: "worker_server_2 pid")
IO.inspect(:sys.get_state(worker_server_2), label: "worker_server_2 state")
