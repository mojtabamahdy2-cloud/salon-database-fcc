#! /bin/bash

echo -e "\n~~ Welcome to the salon ~~\n"

PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

MAIN_MENU() {

if [[ $1 ]]
then 
echo $1
fi

  # giving out the services
  echo -e "\nHow may I help you today?"
  echo "$($PSQL "select service_id, name from services order by service_id")" | while read SERVICE_ID BAR SERNAME
  do 
  echo "$SERVICE_ID) $SERNAME"
  done

  echo -e "\nEnter the service ID for the service you want"
  read SERVICE_ID_SELECTED

  case $SERVICE_ID_SELECTED in
  1) SERVICE;;
  2) SERVICE;;
  3) SERVICE;;
  *) MAIN_MENU "Please enter a valid option.";;
  esac
  

}

SERVICE () {

  echo -e "\nPlease give us your phone number"
  read CUSTOMER_PHONE
  # checking if the customer exists or not 
  CUSTOMER_ID=$($PSQL "select customer_id from customers where phone='$CUSTOMER_PHONE'")
  CUSTOMER_NAME=$($PSQL "select name from customers where phone='$CUSTOMER_PHONE'")
 

  if [[ -z $CUSTOMER_ID ]]
  then 
  # let's add him
  echo -e "\nYou're new, give us your name"
  read CUSTOMER_NAME
  NEW_CUST=$($PSQL "insert into customers (name, phone) values ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
  CUSTOMER_ID=$($PSQL "select customer_id from customers where name='$CUSTOMER_NAME' and phone='$CUSTOMER_PHONE'")
  
  fi 

  echo -e "\nWhen would you like this service?"
  read SERVICE_TIME

  NEW_APT=$($PSQL "insert into appointments (customer_id, service_id, time) values($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
  
  SERVICE_NAME=$($PSQL "select name from services where service_id =$SERVICE_ID_SELECTED")
  
  echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
  
}

MAIN_MENU



