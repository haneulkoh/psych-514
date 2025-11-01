#!/bin/bash

for str in A_B-C_D 1_2-3_4 aa_bb-cc_dd
do
  # Extract pieces using Bash pattern matching (no sed)
  first=${str%%_*}        # before first underscore
  rest=${str#*_}          # after first underscore
  second=${rest%%-*}      # before dash
  rest2=${rest#*-}        # after dash
  third=${rest2%%_*}      # before underscore
  fourth=${rest2#*_}      # after underscore

  # Print results (matching lesson 2 style)
  echo "$first"
  echo "$second"
  echo "$second-$third"
  echo "$fourth"

  # foo string
  echo "foo-${first}_${second}"

  echo
done

# -------------------------
# Regex explanation:
# (.*)  = greedy match capturing any characters
# _ and - are matched literally
# We capture 4 groups total:
#   1 = first element (A / 1 / aa)
#   2 = second element (B / 2 / bb)
#   3 = third element (C / 3 / cc)
#   4 = fourth element (D / 4 / dd)
# \1, \2, etc. insert those groups back in the desired format

