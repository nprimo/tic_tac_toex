defmodule TicTacToex do
  use GenServer

  @impl true
  def init(_init_arg) do
    {:ok, %Game{}}
  end

  @impl true
  def handle_call(:status, _from, state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call({:move, move}, _from, state) do
    case make_move(state, move) do
      {:ok, new_state} ->
        {:reply, "move registered", new_state}

      {:error, reason} ->
        {:reply, reason, state}
    end
  end

  def make_move(game, move) when move <= 9 and move > 0 do
    if Enum.member?(game.moves, move) do
      {:error, game}
    else
      {:ok, Map.update(game, :moves, [], &[move | &1])}
    end
  end

  def make_move(_game, move) do
    {:error, "move #{move} out of bound"}
  end
end
