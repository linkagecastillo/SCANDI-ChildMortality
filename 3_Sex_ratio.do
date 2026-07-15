
***IMR aproximation***

use 1880_census.dta, clear

*Only keeping children with parents in the household
keep if poplocse!=0|momlocse!=0
keep if age>=0&age<5
rename phidse hhidse 
*we merge with the household census to obtain urban residence
merge m:1 hhidse using 1880_hh, keep(1 3) nogen 

keep pidse year age sex birthyr urban     

save dataset_SR, replace 

*We repeat for each census
foreach x in 1890 1900 1910 {
	
use `x'_census.dta, clear
keep if poplocse!=0|momlocse!=0
keep if age>=0&age<5
rename phidse hhidse 

merge m:1 hhidse using `x'_hh, keep(1 3) nogen 

keep pidse year age sex birthyr urban     

append using dataset_SR
save dataset_SR, replace 
}

****************************************************************************************************************************************************

use dataset_SR, clear

*We merge the parents dataset to obtain hisclass
merge 1:1 year pidse using parents_data, nogen keep(1 3)

*Creating collapsed social class categories
gen hisclass_cat = 1 if hisclass==1 | hisclass==2
replace hisclass_cat = 2 if hisclass==3 | hisclass==4  | hisclass==5
replace hisclass_cat = 3 if hisclass==6   | hisclass==7
replace hisclass_cat = 4 if hisclass==8
replace hisclass_cat= 5 if hisclass==9 | hisclass==10
replace hisclass_cat= 6 if hisclass==11 | hisclass==12
replace hisclass_cat = 7 if hisclass==-1

label define ses 1 "Higher white-collar" 2 "Lower white-collar" 3 "Skilled workers" 4 "Farmers, fishermen" 5 "Lower-skilled workers" 6 "Unskilled workers" 7 "NA" 
label values hisclass_cat ses

save dataset_SR, replace 


