IO.inspect(self(), label: "main pid")

Todo.System.run()
# IO.inspect(registry_pid = Process.whereis(Todo.ProcessRegistry), label: "registry pid")
# IO.inspect(Process.info(registry_pid, [:registered_name, :links]), label: "registry registered name & links")
# IO.inspect(database_pid = Process.whereis(Todo.Database), label: "database pid")
# IO.inspect(Process.info(database_pid, [:registered_name, :links]), label: "database registered name & links")
# IO.inspect(cache_pid = Process.whereis(Todo.Cache), label: "cache pid")
# IO.inspect(Process.info(cache_pid, [:registered_name, :links]), label: "cache registered name & links")

# Todo.ProcessRegistry.start()
# Todo.DatabaseWorker.start({"database", 7})
# Todo.Database.start()
# IO.inspect(Registry.select(Todo.ProcessRegistry, [{{:"$1", :"$2", :"$3"}, [], [{{:"$1", :"$2", :"$3"}}]}]), label: "registry pid")
# Todo.DatabaseWorker.store(7, "reg", "edit")
# IO.inspect(Todo.DatabaseWorker.get(7, "reg"), label: "get")



# :timer.sleep(2000)
# Process.exit(cache_pid, :kill)
# :timer.sleep(2000)
# Process.exit(database_pid, :kill)

# Test Todo.Cache.start
# IO.puts("cache, start")
# {:ok, cache_server} = Todo.Cache.start()
# IO.puts("cache, end")
# IO.inspect(:sys.get_state(cache_server), label: "cache_server, init state")
# IO.inspect(:sys.get_state(Todo.Database), label: "database workers")


# Test Todo.Cache.server_process
# Completely new list should be created, so Todo.List.new should be called.
# File.rm_rf("./database")  # Remove database directory at first.
#
# IO.puts("new my_list, start")
# my_list = Todo.Cache.server_process(cache_server, "my_list")
# IO.puts("new my_list, end")
# IO.inspect(:sys.get_state(my_list), label: "my_list, init")
# IO.inspect(:erlang.phash2("my_list", 3), label: "worker number for my_list")
#
# Todo.Server.add_entry(my_list, %{date: {2025, 01, 21}, subject: "Barber"})
# Todo.Server.add_entry(my_list, %{date: {2025, 01, 22}, subject: "Party"})
# Todo.Server.add_entry(my_list, %{date: {2025, 01, 23}, subject: "Hangover"})
#
# IO.inspect(:sys.get_state(my_list), label: "my_list, after add_entry")
#
# her_list = Todo.Cache.server_process(cache_server, "her_list")
# IO.inspect(:erlang.phash2("her_list", 3), label: "worker number for her_list")
# Todo.Server.add_entry(her_list, %{date: {2025, 01, 21}, subject: "Hairdresser"})
# Todo.Server.add_entry(her_list, %{date: {2025, 01, 22}, subject: "Date"})
# Todo.Server.add_entry(her_list, %{date: {2025, 01, 23}, subject: "Trip"})


# Test Todo.Cache.server_process
# Already created list should be read, so Todo.Database.get should be called.
# my_list = Todo.Cache.server_process(cache_server, "my_list")
# her_list = Todo.Cache.server_process(cache_server, "her_list")
