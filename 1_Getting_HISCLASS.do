
****We first create a dataset with the occupation and geographic information for all individuals in the four censuses. At this stage we already add the conversion to HISCLASS so we have it ready for when we need to retrieve it. 

use 1880_census.dta, clear
keep pidse occ1hisco occ1status occ1relation occ1product year phidse
rename phidse hhidse
merge m:1 hhidse using 1880_hh, keepusing(urban parse) keep(3) nogen
save census_person_occupations, replace

use 1890_census.dta, clear
keep pidse occ1hisco occ1status occ1relation occ1product year phidse
rename phidse hhidse
merge m:1 hhidse using 1890_hh, keepusing(urban parse) keep(3) nogen
append using census_person_occupations
save census_person_occupations, replace

use 1900_census.dta, clear
keep pidse occ1hisco occ1status occ1relation occ1product year phidse
rename phidse hhidse
merge m:1 hhidse using 1900_hh, keepusing(urban parse) keep(3) nogen
append using census_person_occupations
save census_person_occupations, replace

use 1910_census.dta, clear
keep pidse occ1hisco occ1status occ1relation occ1product year phidse
rename phidse hhidse
merge m:1 hhidse using 1910_hh, keepusing(urban parse) keep(3) nogen
append using census_person_occupations
save census_person_occupations, replace

**add hisclass 
***
use census_person_occupations, clear

rename hhidse phidse 
rename occ1hisco hiscose
rename occ1status hiscstatse 
rename occ1relation hiscrelse

quietly do "hisco_to_hisclass.do"

rename hisco_curr_h hiscose 
rename hisco_curr_st hiscstatse
rename hisco_curr_rel hiscrelse

save census_person_occupations, replace

