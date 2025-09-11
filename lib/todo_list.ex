defmodule TodoList do
  alias Todo
  def new(), do: []

  # Using map
  # def add(list, title) do
  #   todo = %{
  #     id: :erlang.unique_integer([:positive]),
  #     title: title,
  #     done: false
  #   }

  #   [todo | list]
  # end

  def add(list, title) do
    todo = %Todo{
      id: :erlang.unique_integer([:positive]),
      title: title
    }

    [todo | list]
  end

  def list(list), do: list

  # def mark_done(list, id) do
  #   Enum.map(list, fn todo ->
  #     if todo.id == id do
  #       %{todo | done: true}
  #     else
  #       todo
  #     end
  #   end)
  # end


  def mark_done(list, id) do
    Enum.map(list, fn
      %Todo{id: ^id} = todo -> %{todo | done: true}
      todo -> todo
    end)
  end

  def delete_todo(list, id) do
    Enum.reject(list, fn todo -> todo.id == id end)
  end

  # def pending(list) do
  #   Enum.filter(list, fn todo -> todo.done == false end)
  # end


  def pending(list) do
    Enum.filter(list, fn %Todo{done: done} -> done == false end)
  end

  def completed(list) do
    Enum.filter(list, fn %Todo{done: done} -> done == true end)
  end

  # def completed(list) do
  #   Enum.filter(list, fn todo -> todo.done == true end)
  # end
end
