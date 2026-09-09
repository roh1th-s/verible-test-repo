#!/usr/bin/sh

./resolve_ignores.sh | xargs verible-verilog-lint --rules_config=verible-lint.rules

#find . -type f \( -name "*.sv" -o -name "*.v" \) \
#  -exec verible-verilog-lint \
#  --rules_config=verible.rules \
#  {} +
