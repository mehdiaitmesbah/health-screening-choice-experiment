version 16
clear
import delimited "scenarios.csv", clear
isid t alt
isid t test
assert _N == 24
bysort t: assert _N == 3
bysort t: egen decisions = total(n)
assert decisions == 43
assert n >= 0 & n == floor(n)
collapse (sum) n, by(test)
egen total = total(n)
assert total == 344
gen part_pct = 100*n/total
format part_pct %5.1f
label define tests 1 "Santé mentale" 2 "Dépistage d'IST" 3 "Vue"
label values test tests
gsort -n
list test n part_pct, noobs
