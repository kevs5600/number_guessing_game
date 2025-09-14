#!/bin/bash
# echo -e "\n~~~~~~Number Guessing Game~~~~~~\n"
PSQL="psql -X --username=freecodecamp --dbname=number_guess --tuples-only -c"
# Generate random number
MIN=1
MAX=1000
RAN_NUM=$(( $RANDOM % (MAX - MIN + 1) + MIN ))
TRY=0
# Main menu
MAIN (){
echo Enter your username:
read USERNAME
USERCHECK=$($PSQL "SELECT * FROM games WHERE username ILIKE '$USERNAME'")
if [[ -z $USERCHECK ]]
then
  echo Welcome, $USERNAME! It looks like this is your first time here.
  ADD_USER $USERNAME
  GAME
else
  echo $USERCHECK | while read USER_ID BAR USER_NAME BAR GAMES_PLAYED BAR BEST_GAME
  do
    echo Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses.
  done
  GAME
fi
}
# Add user to DB
ADD_USER() {
  USER_ADDED=$($PSQL "INSERT INTO games(username) VALUES('$1')")
}

# Game start
GAME() {
  if [[ $TRY = 0 ]]
  then
    echo Guess the secret number between 1 and 1000:
  fi
  read GUESS
  if ! [[ $GUESS =~ [0-9]+$ ]]
  then
    echo That is not an integer, guess again:
    GAME
  fi
  ((TRY++))
  if [[ $GUESS < $RAN_NUM ]]
  then
    echo "It's higher than that, guess again:"
    GAME
  elif [[ $GUESS > $RAN_NUM ]]
  then
    echo "It's lower than that, guess again:"
    GAME
  elif [[ $GUESS = $RAN_NUM ]]
  then
    FINAL_SCORE
  fi
}

FINAL_SCORE() {
  BEST_GAME_CHECK=$($PSQL "SELECT best_game FROM games WHERE username = '$USERNAME'")
  GAMES_CHECK=$($PSQL "SELECT games_played FROM games WHERE username = '$USERNAME'")
  GAMES_CHECK=$((GAMES_CHECK+1))
  if [[ $TRY -lt $BEST_GAME_CHECK || $BEST_GAME_CHECK -eq 0 ]]
  then
    ADD_SCORE=$($PSQL "UPDATE games SET games_played = $GAMES_CHECK, best_game = $TRY WHERE username ILIKE '$USERNAME'")
  else
    ADD_SCORE=$($PSQL "UPDATE games SET games_played = $GAMES_CHECK WHERE username ILIKE '$USERNAME'")
  fi
  if ! [[ -z $ADD_SCORE ]]
  then
    echo You guessed it in $TRY tries. The secret number was $RAN_NUM. Nice job!
  fi
}

MAIN