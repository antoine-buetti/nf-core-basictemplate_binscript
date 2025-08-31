#!/usr/bin/env python3

import sys
import random

if len(sys.argv) != 2:
    print("Usage: something_in_python.py <input_file>")
    sys.exit(1)

input_file = sys.argv[1]

with open(input_file, "r") as infile:
    data = infile.read()

random_numbers = [str(random.random()) for _ in range(10)]
with open("output_processed.txt", "w") as outfile:
    outfile.write("\n".join(random_numbers))

    