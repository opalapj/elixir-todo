# Test Todo.List.new
empty_list = Todo.List.new()
existing_list = Todo.List.new(
  [
    %{date: {2025, 01, 21}, subject: "Dentist"}
  ]
)

IO.inspect(empty_list, label: "empty_list")
IO.inspect(existing_list, label: "existing_list")


# Test Todo.List.add_entry
todo_list = empty_list |>
Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Dentist"}) |>
Todo.List.add_entry(%{date: {2025, 01, 23}, subject: "Shopping"}) |>
Todo.List.add_entry(%{date: {2025, 01, 21}, subject: "Movies"})

IO.inspect(todo_list, label: "todo_list")


# Test Todo.List.entries
filtered_entries = Todo.List.entries(todo_list, {2025, 01, 21})

IO.inspect(filtered_entries, label: "filtered_entries")


# Test Todo.Database.start
File.rm_rf("./database")  # Remove database directory at first.

{:ok, database_server} = Todo.Database.start()

IO.inspect(database_server, label: "database_server pid")
IO.inspect(:sys.get_state(database_server), label: "database_server state")


# Test Todo.Database.store
key_to_store = "some key"
data_to_store = "some data"
Todo.Database.store(key_to_store, data_to_store)

IO.inspect(data_to_store, label: key_to_store)


# Test Todo.Database.get
key_to_get = key_to_store
data_to_get = Todo.Database.get(key_to_get)

IO.inspect(data_to_get, label: key_to_get)


# Test Todo.Server.start
{:ok, todo_server} = Todo.Server.start("todo server")

IO.inspect(todo_server, label: "todo_server pid")
IO.inspect(:sys.get_state(todo_server), label: "todo_server init state")


# Test Todo.Server.add_entry
Todo.Server.add_entry(todo_server, %{date: {2025, 01, 21}, subject: "Dentist"})
Todo.Server.add_entry(todo_server, %{date: {2025, 01, 23}, subject: "Shopping"})
Todo.Server.add_entry(todo_server, %{date: {2025, 01, 21}, subject: "Movies"})

IO.inspect(:sys.get_state(todo_server), label: "todo_server state with entries")


# Test Todo.List.entries
filtered_entries = Todo.Server.entries(todo_server, {2025, 01, 21})

IO.inspect(filtered_entries, label: "filtered_entries")


# Test Todo.Cache.start
{:ok, cache_server} = Todo.Cache.start()

IO.inspect(cache_server, label: "cache_server pid")
IO.inspect(:sys.get_state(cache_server), label: "cache_server init state")


# Test Todo.Cache.server_process
my_list = Todo.Cache.server_process(cache_server, "My list")

IO.inspect(my_list, label: "my_list pid")
IO.inspect(:sys.get_state(my_list), label: "my_list init state")

Todo.Server.add_entry(my_list, %{date: {2025, 01, 21}, subject: "Hairdresser"})
Todo.Server.add_entry(my_list, %{date: {2025, 01, 22}, subject: "Date"})
Todo.Server.add_entry(my_list, %{date: {2025, 01, 23}, subject: "Trip"})

IO.inspect(:sys.get_state(my_list), label: "my_list state with entries")

his_list = Todo.Cache.server_process(cache_server, "His list")

IO.inspect(his_list, label: "his_list pid")
IO.inspect(:sys.get_state(his_list), label: "his_list init state")

Todo.Server.add_entry(his_list, %{date: {2025, 01, 21}, subject: "Hairdresser"})
Todo.Server.add_entry(his_list, %{date: {2025, 01, 22}, subject: "Date"})
Todo.Server.add_entry(his_list, %{date: {2025, 01, 23}, subject: "Trip"})

IO.inspect(:sys.get_state(his_list), label: "his_list state with entries")
