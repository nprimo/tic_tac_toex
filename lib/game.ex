defmodule Game do
  defstruct moves: [], winner: "", last_player_moved: nil
end

defimpl Inspect, for: Game do
  def inspect(game, _opts) do
    # For each of the nine position available, mark "X", "O" or the position
    # number based on the move turn
    board =
      1..9
      |> Enum.map(fn board_pos ->
        case Enum.find_index(game.moves, &(&1 == board_pos)) do
          nil -> board_pos
          move_turn when rem(move_turn, 2) == 0 -> "X"
          _ -> "O"
        end
      end)

    """
         |     |
      #{Enum.at(board, 0)}  |  #{Enum.at(board, 1)}  |  #{Enum.at(board, 2)} 
    _____|_____|_____
         |     |
      #{Enum.at(board, 3)}  |  #{Enum.at(board, 4)}  |  #{Enum.at(board, 5)} 
    _____|_____|_____
         |     |
      #{Enum.at(board, 6)}  |  #{Enum.at(board, 7)}  |  #{Enum.at(board, 8)}
         |     |

    ----
    Winner: #{game.winner}
    """
  end
end
