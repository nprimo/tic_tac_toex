#!/usr/bin/env elixir
Mix.install([
  {:phoenix_playground, "~> 0.1.8"}
])

defmodule TicTacToex.Web do
  alias Phoenix.LiveView.JS
  use Phoenix.LiveView

  @game "game"

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Phoenix.PubSub.subscribe(PhoenixPlayground.PubSub, @game)
    end

    {:ok,
     socket
     |> assign(:moves, [])
     |> assign(:player_id, socket.id)
     |> assign(:last_move, nil)}
  end

  @impl true
  def handle_event("move", %{"player_id" => player_id} = payload, socket) do
    last_move = Map.get(socket.assigns, :last_move)

    case player_id do
      ^last_move ->
        {:noreply, socket}

      _ ->
        Phoenix.PubSub.broadcast(PhoenixPlayground.PubSub, @game, {:move, payload})
        {:noreply, socket}
    end
  end

  @impl true
  def handle_info({:move, payload}, socket) do
    new_moves = socket.assigns.moves ++ [Map.get(payload, "pos")]

    {:noreply,
     socket
     |> assign(:moves, new_moves)
     |> assign(:last_move, Map.get(payload, "player_id"))}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <head>
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>Tic tac toe</title>
      <style>
        body {
          display: flex;
          justify-content: center;
          align-items: center;
          min-height: 100vh;
          margin: 0;
        }
        .grid-container {
          display: grid;
          grid-template-columns: repeat(3, 1fr);
          gap: 1rem;
        }
       .grid-item {
            width: 100px; /* Optional: Sets a fixed size */
            height: 100px;
            border: 1px solid black;
            padding: 1rem;
            text-align: center;
            cursor: pointer;
          }
      </style>
    </head>
    <body>
      <div class='grid-container'>
        <%= for pos <- 1..9 do %>
        <%= if Enum.member?(@moves, pos) do %>
          <button 
            class='grid-item'
          >{calculate_symbol(@moves, pos)}</button>
          <% else %>
          <button 
            phx-click={JS.push("move", value: %{pos: pos, player_id: @player_id})}
            class='grid-item'
          >{pos}</button>
          <% end %>
        <% end %>
      </div>
    </body>
    """
  end

  def calculate_symbol(moves, position) do
    move_turn = Enum.find_index(moves, &(&1 == position))

    case rem(move_turn, 2) do
      0 -> "X"
      _ -> "0"
    end
  end
end

PhoenixPlayground.start(live: TicTacToex.Web)
