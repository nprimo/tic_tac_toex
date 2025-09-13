defmodule Game do
  defstruct moves: []
end

defimpl Inspect, for: Game do
  def inspect(game, _opts) do
    board =
      1..9
      |> Enum.map(fn elem ->
        case Enum.find_index(game.moves, &(&1 == elem)) do
          nil -> " "
          x when rem(length(game.moves) - x + 1, 2) == 0 -> "X"
          _ -> "O"
        end
      end)

    """
         |     |
      #{Enum.at(board, 0)}  |  #{Enum.at(board, 1)}  | #{Enum.at(board, 2)} 
    _____|_____|_____
         |     |
      #{Enum.at(board, 3)}  |  #{Enum.at(board, 4)}  | #{Enum.at(board, 5)} 
    _____|_____|_____
         |     |
      #{Enum.at(board, 6)}  |  #{Enum.at(board, 7)}  |  #{Enum.at(board, 8)}
         |     |
    """
  end
end
