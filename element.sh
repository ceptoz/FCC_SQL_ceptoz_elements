#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

MAIN_FUNCTION() {
  if [[ -z $1 ]]
    then
    echo "Please provide an element as an argument."
    else
    if [[ $1 =~ ^[0-9]+$ ]]
      then
      IFS='|' read -r T ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING BOILING TYPE <<< "$($PSQL "SELECT * FROM elements FULL JOIN properties USING(atomic_number) FULL JOIN types USING(type_id) WHERE atomic_number=$1")"
      
      elif [[ $1 =~ ^[A-Za-z]{1,2}$ ]]
      then
      IFS='|' read -r T ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING BOILING TYPE <<< "$($PSQL "SELECT * FROM elements FULL JOIN properties USING(atomic_number) FULL JOIN types USING(type_id) WHERE symbol='$1'")"
      
      else
      IFS='|' read -r T ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING BOILING TYPE <<< "$($PSQL "SELECT * FROM elements FULL JOIN properties USING(atomic_number) FULL JOIN types USING(type_id) WHERE name='$1'")"
    fi
    
    if [[ -z $T ]]
      then
      echo "I could not find that element in the database."
      else
      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
    fi
  fi
}

MAIN_FUNCTION $1