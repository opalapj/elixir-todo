IO.inspect(self(), label: "main pid")

# Test Todo.Cache.start
{:ok, cache_server} = Todo.Cache.start()

IO.inspect(cache_server, label: "cache_server pid")
IO.inspect(:sys.get_state(cache_server), label: "cache_server init state")


# Test Todo.Cache.server_process
IO.puts("get my list - start")
my_list = Todo.Cache.server_process(cache_server, "My list")
IO.puts("get my list - end")

IO.inspect(my_list, label: "my_list pid")
# IO.inspect(:sys.get_state(my_list), label: "my_list")

IO.puts("get his list - start")
his_list = Todo.Cache.server_process(cache_server, "His list")
IO.puts("get his list - end")

IO.inspect(his_list, label: "his_list pid")
# IO.inspect(:sys.get_state(his_list), label: "his_list")

IO.inspect(:sys.get_state(cache_server), label: "cache_server state")
