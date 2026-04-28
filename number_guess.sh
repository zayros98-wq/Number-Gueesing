#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo "Enter your username:"
read USERNAME

USER_CHECK=$($PSQL "SELECT COUNT(*) FROM data WHERE name='$USERNAME'")
USER_CHECK=$(echo $USER_CHECK | xargs)

if [[ $USER_CHECK -eq 0 ]]
then
  echo "Welcome, $USERNAME! It looks like this is your first time here."
else
  USER_STATS=$($PSQL "SELECT COUNT(*), MIN(guess_took) FROM data WHERE name='$USERNAME'")
  IFS="|" read GAMES_PLAYED BEST_GAME <<< "$USER_STATS"

  GAMES_PLAYED=$(echo $GAMES_PLAYED | xargs)
  BEST_GAME=$(echo $BEST_GAME | xargs)

  echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

SECRET_NUMBER=$((1 + RANDOM % 1000))
TRIES=0

echo "Guess the secret number between 1 and 1000:"

while true
do
  read GUESS

  if ! [[ $GUESS =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  ((TRIES++))

  if [[ $GUESS -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  elif [[ $GUESS -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  else
    echo "You guessed it in $TRIES tries. The secret number was $SECRET_NUMBER. Nice job!"
    $PSQL "INSERT INTO data(name, games_played, guess_took) VALUES('$USERNAME', 1, $TRIES)" > /dev/null
    break
  fi
done