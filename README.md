# Tic-Tac-Toe

Tic-Tac-Toe is a game for two players who share one laptop. X always goes first. Click a square to put your mark there. Then it is the other player's turn. In the real game, the first player to get three marks in a row, across, down, or corner to corner, wins.

## Make your own copy

1. On GitHub, fork this repository, so that you have your own copy in your account.
2. In Xcode, choose **Integrate > Clone…**, and clone your fork, not mine.

The page **Copy a Game from GitHub** on our class website shows each step.

## How to run the game

1. Open the game's folder and double-click **TicTacToe.xcodeproj**. Xcode opens.
2. At the top of the Xcode window, find the menu that names a device. Make sure it says **My Mac**.
3. Press **Command-R**, or click the triangle-shaped **Run** button.

The first run takes a minute while Xcode builds the app. After that, the game opens in its own window on your Mac, and you can play.

## How the game plays now

- The board has nine squares. X goes first.
- Click a square, and the mark of the player whose turn it is goes there.
- After each click, the turn passes to the other player.
- A player can click a square that is already taken. The mark in that square changes.

## What the game does not do yet

- The game does not notice three in a row, so nobody ever wins.
- The game does not notice a full board. After nine clicks, the turns still change.
- There is no button to start a new game. To play again, quit the game and run it again.
- There is no computer player. You need two people to play.

## The code

The code is in three files, listed on the left in Xcode.

- **TicTacToeView.swift** is the game. Start reading here.
  - `board` is a list of nine `String` values, one for each square: `"X"`, `"O"`, or `""` for an empty square. The squares have the indexes 0 to 8, from left to right, top row first.
  - `currentPlayer` is a `String`: `"X"` or `"O"`.
  - `message` is a `String`. The screen shows it under the board.
  - `play(at:)` runs when a square is clicked. Its parameter, `index`, is the index of the square that was clicked. It puts the current player's mark on that square, then calls `switchPlayer()`.
  - `switchPlayer()` passes the turn to the other player.
- **SquareView.swift** draws one square, with an X, an O, or nothing in it.
- **TicTacToeApp.swift** starts the app.

Some code only draws the screen. You do not need to change it, or to understand every line of it. Each part like this has a comment that says "You do not need to change this":

- in **TicTacToeView.swift**, the code under the comment `// The board.`, from `LazyVGrid` to `.animation`, which draws the nine squares,
- all of **SquareView.swift**, except its `// TRY:` comment,
- all of **TicTacToeApp.swift**.

## Three things to try

Look for comments that start with `// TRY:`. They mark safe places to experiment. Here are three to start with.

1. **Change the marks.** In **SquareView.swift**, find `Image(systemName: "xmark")`. Try `"star.fill"`, `"heart.fill"`, or `"snowflake"`. Change the colours too.
2. **Let O go first.** In **TicTacToeView.swift**, find `@State var currentPlayer: String = "X"`. What do you need to change? Does anything else on the screen change with it?
3. **Start with a mark on the board.** Find the line that makes the board: `["", "", "", "", "", "", "", "", ""]`. Put `"X"` in one of the empty strings. First, use the diagram in the comment above it to predict which square it will be in. Then run the game.

If something stops working, press **Command-Z** to undo, or ask a classmate or me. Every programmer breaks things, and we learn from it.

## Credits

I wrote this starter game for my ICS3U course at Lakefield College School.

When you change the game, add to this list. Name any AI tool you used and what you used it for. Name any code, images, or sounds that came from somewhere else, and say where they came from.

- Starter game: Mr. Gordon, ICS3U
