#!/bin/bash
# Simple Banking Application

name=""
acc_no=""
balance=0
created=0

while true
do
  echo ""
  echo "===== SIMPLE BANK ====="
  echo "1. Create Account"
  echo "2. Deposit"
  echo "3. Withdraw"
  echo "4. Display Balance"
  echo "0. Exit"
  read -p "Choose an option: " choice

  if [ "$choice" = "1" ]; then
    read -p "Enter account number: " acc_no
    read -p "Enter customer name: " name
    read -p "Enter opening balance: " balance
    created=1
    echo "Account created successfully!"
  elif [ "$choice" = "2" ] && [ $created -eq 1 ]; then
    read -p "Enter amount to deposit: " amt
    balance=$((balance + amt))
    echo "Deposited Rs.$amt. New balance: Rs.$balance"
  elif [ "$choice" = "3" ] && [ $created -eq 1 ]; then
    read -p "Enter amount to withdraw: " amt
    if [ $amt -gt $balance ]; then
      echo "Insufficient balance! Transaction declined."
    else
      balance=$((balance - amt))
      echo "Withdrawn Rs.$amt. New balance: Rs.$balance"
    fi
  elif [ "$choice" = "4" ] && [ $created -eq 1 ]; then
    echo "Account No : $acc_no"
    echo "Name       : $name"
    echo "Balance    : Rs.$balance"
  elif [ "$choice" = "0" ]; then
    echo "Thank you for banking with us!"
    break
  else
    echo "Create an account first or choose a valid option."
  fi
done
