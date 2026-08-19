#!/bin/bash
#
# simple-interest.sh
# A Bash script calculator to compute simple interest based on user input.
#
# Simple Interest formula: SI = (P * R * T) / 100
#   P = Principal amount
#   R = Rate of interest (per annum, in %)
#   T = Time period (in years)

echo "===== Simple Interest Calculator ====="

# Prompt user for input fields
read -p "Enter Principal amount: " principal
read -p "Enter Rate of interest (%): " rate
read -p "Enter Time period (years): " time

# Calculate simple interest using bc for floating point arithmetic
simple_interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)

# Display the result
echo "---------------------------------------"
echo "Principal Amount   : $principal"
echo "Rate of Interest   : $rate%"
echo "Time Period         : $time year(s)"
echo "Simple Interest      : $simple_interest"
echo "---------------------------------------"
