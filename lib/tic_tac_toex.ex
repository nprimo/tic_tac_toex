defmodule TicTacToex do
  use GenServer

  @impl true
  def init(_init_arg) do
    {:ok, %Game{}}
  end

  @impl true
  def handle_call(:status, _from, state) do
    dbg(state.moves)

    {:reply, state, state}
  end

  @impl true
  def handle_call({:move, _}, from, %{last_player_moved: last_player_moved} = state)
      when last_player_moved == from,
      do: {:reply, "next player to move", state}

  @impl true
  def handle_call({:move, move}, from, state) do
    case make_move(state, move) do
      {:ok, new_state} ->
        winner = get_winner(new_state.moves)
        new_state = Map.update(new_state, :winner, "", fn _ -> winner end)
        new_state = Map.update(new_state, :last_player_moved, "", fn _ -> from end)
        dbg(new_state)
        {:reply, new_state, new_state}

      {:error, reason} ->
        {:reply, reason, state}
    end
  end

  def get_winner(moves) do
    player_1 =
      moves
      |> Enum.with_index()
      |> Enum.filter(fn {_move, index} -> rem(index, 2) == 0 end)
      |> Enum.map(fn {move, _index} -> move end)
      |> dbg

    player_2 =
      moves
      |> Enum.with_index()
      |> Enum.filter(fn {_move, index} -> rem(index, 2) == 1 end)
      |> Enum.map(fn {move, _index} -> move end)
      |> dbg

    cond do
      has_won?(player_1) ->
        "player 1"

      has_won?(player_2) ->
        "player 2"

      true ->
        ""
    end
  end

  def has_won?(moves) when length(moves) < 3, do: false

  def has_won?(moves) do
    winning_combos = [
      # horizontal
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 9],
      # vertical
      [1, 4, 7],
      [2, 5, 8],
      [3, 6, 9],
      # diagonal
      [1, 5, 9],
      [3, 5, 7]
    ]

    Enum.any?(winning_combos, fn combo ->
      # Check if all numbers in the combo are present in the player's moves.
      Enum.all?(combo, fn move ->
        Enum.member?(moves, move)
      end)
    end)
  end

  def make_move(%{winner: winner} = state, _move) when winner != "", do: {:error, state}

  def make_move(game, move) when move <= 9 and move > 0 do
    if Enum.member?(game.moves, move) do
      {:error, game}
    else
      {:ok, Map.update(game, :moves, [], &([move] ++ &1))}
    end
  end

  def make_move(_game, move) do
    {:error, "move #{move} out of bound"}
  end
end
