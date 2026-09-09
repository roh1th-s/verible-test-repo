#!/bin/bash

./resolve_ignores.sh | xargs verible-verilog-format --indentation_spaces=8 --column_limit=120 --inplace
