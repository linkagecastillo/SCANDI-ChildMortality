
***Now we create the analytical sample 

use 1880_census.dta, clear

*Only keep children with a parent in the household
keep if poplocse!=0|momlocse!=0
keep if age>=1&age<10
rename pidse pidse_i
*Get pidse of the mother
drop pernum
rename momlocse pernum
merge m:1 year phidse pernum using 1880_census.dta, keep(1 3) keepusing(pidse) nogen  
rename pidse pidse_m
*We create a variable counting the number of individuals which identify each woman as their mother
bysort pidse_m: gen sibship=_N
*mother is the default, but we also do it for fathers
drop pernum
rename poplocse pernum
merge m:1 year phidse pernum using 1880_census.dta, keep(1 3) keepusing(pidse) nogen  
bysort pidse: gen sibship_temp=_N
*now we replace the sibship variable in case the mother is missing
replace sibship=sibship_temp if pidse_m==.
drop pidse_m pidse 
rename pidse_i pidse 
rename phidse hhidse 
*we need geographic information from the household census so we merge it
merge m:1 hhidse using 1880_hh, keep(1 3) nogen 
rename hhidse phidse 

keep pidse year age sex birthyr bplcntry bplse bplparse urban countyse parse cntyhistse  sibship

format parse %12.0f
format bplparse %12.0f

save dataset_v0, replace 

foreach x in 1890 1900 1910 {
	
use `x'_census.dta, clear
keep if poplocse!=0|momlocse!=0
keep if age>=1&age<10
rename pidse pidse_i
drop pernum
rename momlocse pernum
merge m:1 year phidse pernum using `x'_census.dta, keep(1 3) keepusing(pidse) nogen  
rename pidse pidse_m
bysort pidse_m: gen sibship=_N
drop pernum
rename poplocse pernum
merge m:1 year phidse pernum using `x'_census.dta, keep(1 3) keepusing(pidse) nogen  
bysort pidse: gen sibship_temp=_N
replace sibship=sibship_temp if pidse_m==.
drop pidse_m pidse 
rename pidse_i pidse 
rename phidse hhidse 
merge m:1 hhidse using `x'_hh, keep(1 3) nogen 
rename hhidse phidse 

cap rename bplcountry bplcntry
keep pidse year age sex birthyr bplcntry bplse bplparse urban countyse parse  sibship

format parse %12.0f
format bplparse %12.0f

append using dataset_v0
save dataset_v0, replace 
}

*Now we have our analytical sample with certain demographic information, but we need information about the parents and the link to the SDI to finish the dataset


****************************************************************************************************************************************************

use dataset_v0, clear

*Merging parents information 
merge 1:1 year pidse using parents_data, nogen keep(1 3)

*Merging with linked data from the SDI, we keep the full sample for comparison 
merge 1:1 year pidse using "panel_1880_1910_db_20240930", keep(1 3) 

*migration of parents
gen father_mig=.
replace father_mig=1 if bplurban_f==urban &urban==1  /*rural rural*/
replace father_mig=2 if bplurban_f!=urban &urban==2 /*rural to urban*/
replace father_mig=3 if bplurban_f==urban &urban==2 /*urban to urban*/
replace father_mig=4 if bplurban_f!=urban &urban==1 /*urban to rural*/ 
replace father_mig=0 if bplparse_f==bplparse 
replace father_mig=9 if bplparse_f==.

gen mother_mig=.
replace mother_mig=1 if bplurban_m==urban &urban==1 /*rural rural*/
replace mother_mig=2 if bplurban_m!=urban &urban==2 /*rural to urban*/
replace mother_mig=3 if bplurban_m==urban &urban==2 /*urban to urban*/
replace mother_mig=4 if bplurban_m!=urban &urban==1 /*urban to rural*/ 
replace mother_mig=0 if bplparse_m==bplparse 
replace mother_mig=9 if bplparse_m==.

cap label drop migration_lbl
label define migration_lbl 0 "Non migrant" 1 "Rural to rural" 2 "Rural to urban" 3 "Urban to urban" 4 "Urban to rural" 9 "Parent missing"
label val father_mig migration_lbl
label val mother_mig migration_lbl

*Abbreviated hisclass
gen hisclass_cat = 1 if hisclass==1 | hisclass==2
replace hisclass_cat = 2 if hisclass==3 | hisclass==4  | hisclass==5
replace hisclass_cat = 3 if hisclass==6   | hisclass==7
replace hisclass_cat = 4 if hisclass==8
replace hisclass_cat= 5 if hisclass==9 | hisclass==10
replace hisclass_cat= 6 if hisclass==11 | hisclass==12
replace hisclass_cat = 7 if hisclass==-1

label define ses 1 "Higher white-collar" 2 "Lower white-collar" 3 "Skilled workers" 4 "Farmers, fishermen" 5 "Lower-skilled workers" 6 "Unskilled workers" 7 "NA" 
label values hisclass_cat ses

*We create a categorical variable for younger and older children, this will be used for the Appendix only, as we use the age as a discrete variable as control in the models. 
gen age_cat=(age>=5)

*Categorizing number of siblings
gen sibship_size=0
replace sibship_size=1 if sibship==2
replace sibship_size=2 if sibship==3
replace sibship_size=3 if sibship==4
replace sibship_size=4 if sibship>4

*changing variable name to adjust to our version of the SDI
rename sdb7_id recordid

merge m:1 recordid using DB_ver9, keep(1 3) nogen 
rename parse parse_long
***Parish is truncated to harmonize between databases
gen parse = int(parse_long/1000)
*There are some incorrectly assigned years of death so we drop these observations
drop if d_year<=year 

*Dependent variable: death the year following the census
gen dead=0
replace dead=1 if (d_year==1881&year==1880)
replace dead=1 if (d_year==1891&year==1890)
replace dead=1 if (d_year==1901&year==1900)
replace dead=1 if (d_year==1911&year==1910)

tab hisclass_cat year, column
label variable age_cat "5-9 years old"
label variable urban "Urban"
label variable hisclass_cat "HISCLASS"
label variable pres_parents "Parents present"
label variable mom_works "Mother works"
label variable father_mig "Father migration"
label variable mother_mig "Mother migration"
label variable sibship "Sibship size"

label define sib_lbl 0 "None" 1 "1" 2 "2" 3 "3" 4 "4 or more"
label val sibship_size sib_lbl 

save dataset, replace 
