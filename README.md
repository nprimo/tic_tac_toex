# TicTacToex

A simple IEx based Tic Tac Toe game

## How to play

- Start 2 IEx shell

```bash
iex --sname player1 -S mix
# connect to the other shell
iex --sname player2 --remsh player1
```

- Start a game from the player1 shell

```elixir
GenServer.start_link(TicTacToex, "", :abc)
```

- Play the game sending moves using 
```elixir
GenServer.call(:abc, {:move, <number>})
```
