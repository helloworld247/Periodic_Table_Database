#!/bin/bash

# Command for running SQL queries
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only --no-align -c"

# If no argument was given, show a message
if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi

# Find the element by atomic number, symbol or name
ELEMENT=$($PSQL "SELECT atomic_number, name, symbol, types.type, atomic_mass, melting_point_celsius, boiling_point_celsius FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE atomic_number::TEXT = '$1' OR symbol = '$1' OR name = '$1'")

# If nothing was found, show a message
if [[ -z $ELEMENT ]]
then
  echo "I could not find that element in the database."
else

  # Split the result into variables and print the sentence
  IFS="|" read NUMBER NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT"
  echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
fi
