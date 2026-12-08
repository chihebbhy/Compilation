# Run all:  powershell -ExecutionPolicy Bypass -File test_commands.ps1
# Or copy one line at a time from the project folder.
Set-Location $PSScriptRoot

# 1. Main tests: expect 32/32
python tests/run_tests.py

# 2. Extension tests: expect three OK
python tests/test_bonus.py

# 3. Words + export NFA, DFA, minimal DFA: expect OUI, OUI, NON
python src/main.py "(a|b)*abb" abb aabb ab --dot automates/test_nfa.dot --afd automates/test_dfa.dot --min automates/test_min.dot

# 4. Equivalent regexes: expect Equivalentes
python src/main.py --equiv "(a|b)*" "(a*b*)*"

# 5. Different regexes: expect Non equivalentes (contre-exemple : @)
python src/main.py --equiv "a*" "a+"

# 6. Syntax error: expect one error at position 2
python src/main.py "(a"

# 7. Error recovery: expect two errors, positions 2 and 4
python src/main.py "a||b)*" --recup

# 8. Draw the NFA (needs command 3 first)
dot -Tpng automates/test_nfa.dot -o automates/test_nfa.png
