PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

INPUT=$1

if [[ ! -z $INPUT ]]
then 
  SELECTION_RESULT=$($PSQL "SELECT e.atomic_number, e.symbol, e.name, p.atomic_mass, 
                          p.melting_point_celsius, p.boiling_point_celsius, t.type
                          FROM elements e
                          JOIN properties p USING(atomic_number)
                          JOIN types t USING(type_id)
                          WHERE e.atomic_number::TEXT = '$INPUT'
                          OR LOWER(e.symbol) = LOWER('$INPUT')
                          OR LOWER(e.name) = LOWER('$INPUT');")
  
  if [[ $SELECTION_RESULT ]]
  then
    IFS='|' read ATOMIC_NUMBER SYMBOL NAME ATOMIC_MASS MELTING BOILING TYPE <<< "$SELECTION_RESULT"

    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  else
    echo "I could not find that element in the database."
  fi
else 
  echo "Please provide an element as an argument."
fi
