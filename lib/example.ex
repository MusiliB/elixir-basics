# struct type
defmodule Membership do
  defstruct [:type, :price]
end

# struct type
defmodule User do
  defstruct [:name, :membership]
end

defmodule Example do
  use Application

  # @x 5

  def start(_type, _args) do
    # code
    Example.main()
    Supervisor.start_link([], strategy: :one_for_one)
  end

  @spec my_sum(number(), number()) :: number()
  def my_sum(num1, num2) do
    num1 + num2
  end

  def greet_name(name) do
    IO.puts("Hello, this is my function #{name}")
  end

  def numbers_list(numbers) do
    Enum.map(numbers, fn n -> n * 2 end)
  end

  def create_person(name, age) do
    %{name: name, age: age}
  end

  def sum_and_average(numbers) do
    sum = Enum.sum(numbers)
    avg = sum / Enum.count(numbers)
    {sum, avg}
  end

  def print_numbers(numbers) do
    numbers |> Enum.join(" ") |> IO.puts()
  end

  def get_numbers_from_user() do
    IO.puts("Enter numbers separated by spaces: ")
    user_input = IO.gets("") |> String.trim()
    String.split(user_input, " ") |> Enum.map(&String.to_integer/1)
  end

    def print_person(%{name: name, age: age}) do
    IO.puts("Name: #{name}, Age: #{age}")
  end

  def main do
    # name = "Brian"
    # status = Enum.random([:gold, :silver, :bronze, :"not a member"])

    # if status === :gold do
    #   IO.puts("Welcome to the fancy lounge, #{name}")
    # else
    #   IO.puts("Got lost")
    # end
    # case status do
    #    :gold -> IO.puts("Welcome to the fancy lounge, #{name}")
    #    :"not a member" -> IO.puts("Get subscribed")
    #    _ -> IO.puts("Get out bro")
    # end
    # IO.puts("This\nis\nmessage")
    #  IO.puts("After")
    #  a = 10
    #  b = 2
    #  IO.puts(a /b)
    # IO.puts(Float.ceil(0.5))
    # IO.puts(Integer.gcd(25,10))
    # time = Time.new!(16, 04, 0, 0)
    # date = Date.new!(2025, 1, 1)
    # dateTime = DateTime.new!(date, time, "Etc/UTC")
    # IO.inspect(time)
    # IO.inspect(date)
    # IO.inspect(dateTime)
    # IO.puts(dateTime.year)
    # time = DateTime.new!(Date.new!(2026, 1, 1), Time.new!(0, 0, 0, 0), "Etc/UTC")
    # time_to = DateTime.diff(time, DateTime.utc_now())
    # # IO.puts(time_to)

    # days = div(time_to, 86_400)
    # # IO.puts("Days")
    # IO.puts(days)
    # # IO.puts("Hours")
    # hours = div(rem(time_to, 86_400), 60 * 60)
    # IO.puts(hours)
    # # IO.puts("Minutes")
    # minutes = div(rem(time_to, 3600), 60)
    # IO.puts(minutes)
    # # IO.puts("Seconds")
    # seconds = rem(time_to, 60)
    # # IO.puts(seconds)
    # IO.puts("Time until new year: #{days} days, #{hours} hours, #{minutes} mins, #{seconds} seconds ")
    # memberships = {:bronze, :silver}
    # memberships = Tuple.append(memberships, :gold)
    # IO.inspect(memberships)

    # prices = {5,10,15}
    # avg = Tuple.sum(prices) / tuple_size(prices)
    # IO.puts(avg)

    # !Tuples
    # IO.puts("Avg price for #{elem(memberships, 0)}, #{elem(memberships, 1)}, #{elem(memberships,2)} is #{avg}")
    # user1 = {"Master", :gold}
    # user2 = {"Brian", :gold}
    # user3 = {"Kelly", :silver}
    # {name, membership} = user1;
    # IO.puts("#{name} has #{membership} membership status")
    # {name, membership} = user2;
    # IO.puts("#{name} has #{membership} membership status")
    # {name, membership} = user3;
    # IO.puts("#{name} has #{membership} membership status")

    # gold_membership = %Membership{type: :gold, price: 25}
    # silver_membership = %Membership{type: :silver, price: 20}
    # bronze_membership = %Membership{type: :bronze, price: 15}
    # none_membership = %Membership{type: :none, price: 0}

    # ?Map
    # memberships = %{
    #   gold: :gold,
    #   silver: :silver,
    #   bronze: :bronze,
    #   none: 0
    # }

    #  prices = %{
    #   gold: 30,
    #   silver: 20,
    #   bronze: 10,
    #   none: 0
    # }

    # ? List
    # users = [
    #   {"Master", memberships.gold},
    #   {"Brian", memberships.bronze},
    #   {"Kelly", memberships.silver}
    # ]

    # Enum.each(users, fn {name, membership} ->
    #   IO.puts("#{name} has #{membership} membership status, paying #{prices[membership]}")
    # end)

    # users = [
    #   %User{name: "Master", membership: gold_membership},
    #   %User{name: "Brian", membership: silver_membership},
    #   %User{name: "Kelly", membership: bronze_membership},
    #   %User{name: "Null", membership: none_membership}
    # ]

    # Enum.each(users, fn %User{name: name, membership: membership} ->
    #   IO.puts("#{name} has #{membership.type} membership status, paying #{membership.price}")
    # end)

    # correct = :rand.uniform(11) - 1
    # guess = IO.gets("Guess a number between 0 and 10: ") |> String.trim() |> Integer.parse()
    # IO.inspect(guess)

    # Underscore ignores the second parameter

    # case guess do
    #   {result, _} ->
    #     IO.puts("Parse successful #{result}")

    #     if elem(guess,0) == correct do
    #       IO.puts("You win")
    #     else
    #       IO.puts("You guessed, #{elem(guess,0)} the correct was #{correct} ")
    #     end

    #   :error ->
    #     IO.puts("Something went wrong")
    # end

    # case guess do
    #   {result, ""} -> IO.puts("Parse successful #{result}")
    #   {result, other} -> IO.puts("Parse partially successful #{result} and #{other}")
    #   :error -> IO.puts("Something went wrong")
    # end

    # if guess == correct do
    #   IO.puts("You win")
    # else
    #      IO.puts("You guessed, #{guess} the correct was #{correct} ")
    # end

    # ! List Comprehensions

    # grades = [25, 50, 70, 100]

    # new = for n <- grades, do: n + 5
    # IO.inspect(new)

    # new = new ++ [125]
    # new = new ++ [150, 175]
    # final = [5 | new]
    # IO.inspect(final)

    # even = for n <- final, rem(n, 2) == 0, do: n
    # IO.inspect(even)

    numbers = get_numbers_from_user()
    IO.inspect(sum_and_average(numbers))
    {sum, avg} = sum_and_average(numbers)
    IO.puts("The sum is #{sum} the average is #{avg}")


    print_person(%{name: "admin", age: 11})
  end
end
