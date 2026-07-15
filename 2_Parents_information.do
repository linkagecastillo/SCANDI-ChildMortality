
****Now we create a dataset for all the parents present in a household 

*****************************CREATE PARENTS DATASET***********************


use 1880_census.dta, clear
*Add parents pidse*
keep pidse year phidse poplocse momlocse phidse
*Only keep children with a parent present 
keep if poplocse!=0|momlocse!=0
*get info from mother
rename pidse pidse_i
*momlocse indicates the mother in the household
rename momlocse pernum
merge m:1 year phidse pernum using 1880_census.dta, keep(1 3) keepusing(pidse bplparse) nogen  
*now we have the mother's pidse
merge m:1 pidse year using census_person_occupations, keepusing(hisclass hiscose) keep(1 3) nogen 
*change variable names to identify those of the mother
rename pidse pidse_m
rename bplparse bplparse_m
rename hisclass hisclass_m
rename hiscose hiscose_m 
*Get info from father
drop pernum
*poplocse indicates the father in the household
rename poplocse pernum
merge m:1 year phidse pernum using 1880_census.dta, keep(1 3) keepusing(pidse bplparse) nogen  
*now we have the father's pidse
merge m:1 pidse year using census_person_occupations, keepusing(hisclass hiscose) keep(1 3) nogen 
*the father occupation is the default
rename pidse pidse_f 
rename bplparse bplparse_f

*Get hisclass of mother in case hisclass of father is missing 
replace hisclass=hisclass_m if hisclass==.
replace hisclass=hisclass_m if hisclass_m!=-1&hisclass==-1&hisclass_m!=.
drop if hisclass==.

*Indicator if the mom is in the labor market by having a valid HISCO code
gen mom_works=hiscose_m >0&hisclass_m<13

rename phidse hhidse 
*Get urban
merge m:1 hhidse using 1880_hh, keep(1 3) nogen keepusing(urban)
rename hhidse phidse 
*Get presence of parents in household. We have the pidse of the parents, if they are missing it means they are not present in the household
gen pres_parents=2 if pidse_m!=.&pidse_f!=.
replace pres_parents=1 if pidse_f==.&pidse_m!=.
replace pres_parents=0 if pres_parents==.

keep pidse_i hisclass pres_parents mom_works bplpar*
gen year=1880
rename pidse pidse

save parents_data, replace 

*We repeat the process for each census

foreach x in 1890 1900 1910  {

use `x'_census.dta, clear
*Add parents pidse*
keep pidse year phidse poplocse momlocse phidse
*Only keep children with a parent present 
keep if poplocse!=0|momlocse!=0
*get info from mother
rename pidse pidse_i
rename momlocse pernum
merge m:1 year phidse pernum using `x'_census.dta, keep(1 3) keepusing(pidse bplparse) nogen  
merge m:1 pidse year using census_person_occupations, keepusing(hisclass hiscose) keep(1 3) nogen 

rename pidse pidse_m
rename bplparse bplparse_m
rename hisclass hisclass_m
rename hiscose hiscose_m 
*Get info from father
drop pernum
rename poplocse pernum
merge m:1 year phidse pernum using `x'_census.dta, keep(1 3) keepusing(pidse bplparse) nogen  
merge m:1 pidse year using census_person_occupations, keepusing(hisclass hiscose) keep(1 3) nogen 
rename pidse pidse_f 
rename bplparse bplparse_f


*Get hisclass of mother in case hisclass of father is missing 
replace hisclass=hisclass_m if hisclass==.
replace hisclass=hisclass_m if hisclass_m!=-1&hisclass==-1&hisclass_m!=.
drop if hisclass==.

gen mom_works=hiscose_m >0&hisclass_m<13

rename phidse hhidse 
*Get urban
merge m:1 hhidse using `x'_hh, keep(1 3) nogen keepusing(urban)
rename hhidse phidse 
gen pres_parents=2 if pidse_m!=.&pidse_f!=.
replace pres_parents=1 if pidse_f==.&pidse_m!=.
replace pres_parents=0 if pres_parents==.

keep pidse_i hisclass pres_parents mom_works bplpar*
gen year=`x'
rename pidse pidse

append using parents_data 
save parents_data, replace 
}

****We create a codebook with the urban status of each parish. The classification does not change over these four censuses

use 1880_hh.dta, clear
keep parse urban
duplicates drop
save birth_parish, replace
use 1890_hh.dta, clear
keep parse urban
duplicates drop
append using birth_parish 
duplicates drop
save birth_parish, replace
use 1900_hh.dta, clear
keep parse urban
duplicates drop
append using birth_parish 
duplicates drop
save birth_parish, replace
use 1910_hh.dta, clear
keep parse urban
duplicates drop
append using birth_parish 
duplicates drop
save birth_parish, replace

***Using the codebook we are able to assign the urban status of the birthplace of each parent

use parents_data, clear
rename bplparse_f parse 
merge m:1 parse using birth_parish,keep(3) nogen
rename urban bplurban_f
rename parse bplparse_f
rename bplparse_m parse 
merge m:1 parse using birth_parish,keep(3) nogen
rename urban bplurban_m

label define presence_lbl 2 "Both parents" 1 "Father missing" 0 "Mother missing"
label val pres_parents presence_lbl 

save parents_data, replace




