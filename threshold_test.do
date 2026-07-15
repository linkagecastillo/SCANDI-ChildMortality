
*After the blocking, we can create links using JW thresholds

foreach x of numlist 75 80 85 90 95 {


{

use "Men\db_1880_men.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
*last name and first names must exceed threshold
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
*buffer applied
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
*mutual exclusivity is needed
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Men\db_1880_dedup_1_`x'", replace
clear
***

use "Men\db_1880_men.dta, clear
*We got a first set using 2 first names, now we move on to only one name with the remaining unlinked individuals
merge m:1 pidse_a using "Men\db_1880_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Men\db_1880_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Men\db_1880_dedup_2_`x'", replace
clear

***

use "Men\db_1880_dedup_1_`x'", clear
append using "Men\db_1880_dedup_2_`x'"


save "db_1880_dedup_all_`x'", replace
}


}


****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Men\db_1890_men.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Men\db_1890_dedup_1_`x'", replace
clear
***

use "Men\db_1890_men.dta, clear
*
merge m:1 pidse_a using "Men\db_1890_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Men\db_1890_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Men\db_1890_dedup_2_`x'", replace
clear

***

use "Men\db_1890_dedup_1_`x'", clear
append using "Men\db_1890_dedup_2_`x'"


save "db_1890_dedup_all_`x'", replace
}


}

****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Men\db_1900_men.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Men\db_1900_dedup_1_`x'", replace
clear
***

use "Men\db_1900_men.dta, clear
*
merge m:1 pidse_a using "Men\db_1900_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Men\db_1900_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Men\db_1900_dedup_2_`x'", replace
clear

***

use "Men\db_1900_dedup_1_`x'", clear
append using "Men\db_1900_dedup_2_`x'"


save "db_1900_dedup_all_`x'", replace
}


}


****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Men\db_1910_men.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Men\db_1910_dedup_1_`x'", replace
clear
***

use "Men\db_1910_men.dta, clear
*
merge m:1 pidse_a using "Men\db_1910_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Men\db_1910_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Men\db_1910_dedup_2_`x'", replace
clear

***

use "Men\db_1910_dedup_1_`x'", clear
append using "Men\db_1910_dedup_2_`x'"


save "db_1910_dedup_all_`x'", replace
}


}


****************************************************************************************************************************************


foreach x of numlist 75 80 85 90 95 {


{

use "Women\db_1880_women.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Women\db_1880_dedup_1_`x'", replace
clear
***

use "Women\db_1880_women.dta, clear
*
merge m:1 pidse_a using "Women\db_1880_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Women\db_1880_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Women\db_1880_dedup_2_`x'", replace
clear

***

use "Women\db_1880_dedup_1_`x'", clear
append using "Women\db_1880_dedup_2_`x'"


save "db_1880_dedup_all_`x'", replace
}


}


****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Women\db_1890_women.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Women\db_1890_dedup_1_`x'", replace
clear
***

use "Women\db_1890_women.dta, clear
*
merge m:1 pidse_a using "Women\db_1890_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Women\db_1890_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Women\db_1890_dedup_2_`x'", replace
clear

***

use "Women\db_1890_dedup_1_`x'", clear
append using "Women\db_1890_dedup_2_`x'"


save "db_1890_dedup_all_`x'", replace
}


}

****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Women\db_1900_women.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Women\db_1900_dedup_1_`x'", replace
clear
***

use "Women\db_1900_women.dta, clear
*
merge m:1 pidse_a using "Women\db_1900_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Women\db_1900_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Women\db_1900_dedup_2_`x'", replace
clear

***

use "Women\db_1900_dedup_1_`x'", clear
append using "Women\db_1900_dedup_2_`x'"


save "db_1900_dedup_all_`x'", replace
}


}


****************************************************
foreach x of numlist 75 80 85 90 95 {


{

use "Women\db_1910_women.dta, clear
*1st iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1 & jw_fn2 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2 & jw_fn2 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "1"
save "Women\db_1910_dedup_1_`x'", replace
clear
***

use "Women\db_1910_women.dta, clear
*
merge m:1 pidse_a using "Women\db_1910_dedup_1_`x'",
keep if _merge == 1
drop _merge
merge m:1 sdb7_id using "Women\db_1910_dedup_1_`x'",
keep if _merge == 1
drop _merge

*2nd iteration
gen thresh1 = 0.`x'
gen thresh2 = 0.`x'-0.05
gen match1 = 1 if jw_ln4 >= thresh1 & jw_fn1 >= thresh1
gen match2 = 1 if jw_ln4 >= thresh2 & jw_fn1 >= thresh2
bysort pidse_a: egen dup1 = sum(match2)
bysort sdb7_id: egen dup2 = sum(match2)
keep if dup1 == 1 & dup2 == 1 & match1 == 1
keep pidse_a sdb7_id jw_fn1 jw_fn2 jw_fn3 jw_ln4 index
gen iteration = "2"
save "Women\db_1910_dedup_2_`x'", replace
clear

***

use "Women\db_1910_dedup_1_`x'", clear
append using "Women\db_1910_dedup_2_`x'"


save "db_1910_dedup_all_`x'", replace
}


}

*Now that we have the links, we create our analytical sample for each census


use 1880_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==1
rename pidse pidse_a 


merge 1:1 pidse_a using db_1880_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year


save threshold_test, replace 

use 1880_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==2
rename pidse pidse_a 


merge 1:1 pidse_a using db_1880_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1880_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year 

append using threshold_test

save threshold_test, replace 

***************************************************

use 1890_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==1
rename pidse pidse_a 


merge 1:1 pidse_a using db_1890_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year

append using threshold_test

save threshold_test, replace 

use 1890_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==2
rename pidse pidse_a 


merge 1:1 pidse_a using db_1890_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1890_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year 

append using threshold_test
save threshold_test, replace 

************************************************************************************************************************

use 1900_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==1
rename pidse pidse_a 


merge 1:1 pidse_a using db_1900_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year

append using threshold_test

save threshold_test, replace 

use 1900_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==2
rename pidse pidse_a 


merge 1:1 pidse_a using db_1900_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1900_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year 

append using threshold_test
save threshold_test, replace 


***************************************************

use 1910_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==1
rename pidse pidse_a 


merge 1:1 pidse_a using db_1910_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year

append using threshold_test

save threshold_test, replace 

use 1910_census.dta , clear

keep if age>=0&age<11
keep if poplocse!=0|momlocse!=0
keep if sex==2
rename pidse pidse_a 

merge 1:1 pidse_a using db_1910_dedup_all_75, keep(1 3) keepusing(index)
gen link75=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_80, keep(1 3) keepusing(index)
gen link80=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_85, keep(1 3) keepusing(index)
gen link85=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_90, keep(1 3) keepusing(index)
gen link90=_merge==3
drop _merge index

merge 1:1 pidse_a using db_1910_dedup_all_95, keep(1 3) keepusing(index)
gen link95=_merge==3
drop _merge index

keep age pidse_a link* year 

append using threshold_test
save threshold_test, replace 

***we need the pidse of the father, we dont do it for the mother becuase the majority of occupations come from the father

use threshold_test, clear

tab age

rename pidse pidse

merge 1:1 pidse using  1880_census.dta, keep( 3) nogen keepusing(poplocse phidse)

rename pidse pidse_i 
rename poplocse pernum 

merge m:1 pernum phidse using  1880_census.dta, keep( 3) nogen keepusing(pidse)

save EHR_test, replace


use threshold_test, clear

tab age

rename pidse pidse

merge 1:1 pidse using  1890_census.dta, keep( 3) nogen keepusing(poplocse phidse)

rename pidse pidse_i 
rename poplocse pernum 

merge m:1 pernum phidse using  1890_census.dta, keep( 3) nogen keepusing(pidse)

append using EHR_test
save EHR_test, replace

use threshold_test, clear

tab age

rename pidse pidse

merge 1:1 pidse using  1900_census, keep( 3) nogen keepusing(poplocse phidse)

rename pidse pidse_i 
rename poplocse pernum 

merge m:1 pernum phidse using  1900_census, keep( 3) nogen keepusing(pidse)

append using EHR_test
save EHR_test, replace

use threshold_test, clear

tab age

rename pidse pidse

merge 1:1 pidse using  1910_census.dta, keep( 3) nogen keepusing(poplocse phidse)

rename pidse pidse_i 
rename poplocse pernum 

merge m:1 pernum phidse using  1910_census.dta, keep( 3) nogen keepusing(pidse)

append using EHR_test
save EHR_test, replace

*we get the hisclass of the father
merge m:1 pidse year using census_person_occupations , keep(1 3)

gen hisclass_cat=1 if hisclass==1|hisclass==2
replace hisclass_cat=2 if hisclass==3|hisclass==4|hisclass==5
replace hisclass_cat=3 if hisclass==6|hisclass==7
replace hisclass_cat=4 if hisclass==8
replace hisclass_cat=5 if hisclass==9|hisclass==10
replace hisclass_cat=6 if hisclass==11|hisclass==12
replace hisclass_cat=7 if hisclass==-1

tab hisclass_cat link75 if year==1880
tab hisclass_cat link85 if year==1880
tab hisclass_cat link95 if year==1880

tab hisclass_cat link75 if year==1890
tab hisclass_cat link85 if year==1890
tab hisclass_cat link95 if year==1890

tab hisclass_cat link75 if year==1900
tab hisclass_cat link85 if year==1900
tab hisclass_cat link95 if year==1900

tab hisclass_cat link75 if year==1910
tab hisclass_cat link85 if year==1910
tab hisclass_cat link95 if year==1910



use threshold_values, clear


rename socialclass sclass 
rename year yr

	reshape long rate_, i(yr sclass) j(threshold) string

	replace threshold = "0.75" if threshold == "75"
	replace threshold = "0.85" if threshold == "85"
	replace threshold = "0.95" if threshold == "95"

	gen thresh_n = 1 if threshold == "0.75"
	replace thresh_n = 2 if threshold == "0.85"
	replace thresh_n = 3 if threshold == "0.95"

	label define thresh_lbl 1 "JW ≥ 0.75" 2 "JW ≥ 0.85 (baseline)" 3 "JW ≥ 0.95"
	label values thresh_n thresh_lbl

	label define class_lbl 1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A"
	label values sclass class_lbl

	
		rename rate_ linkage_rate

	
twoway 	(connected linkage_rate sclass if yr == 1880 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected linkage_rate sclass if yr == 1880 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected linkage_rate sclass if yr == 1880 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1880") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("") note("N for each threshold: 491417 (0.75), 514489 (0.85), 501074 (0.95)")
graph save rate_1880, replace


twoway 	(connected linkage_rate sclass if yr == 1890 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected linkage_rate sclass if yr == 1890 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected linkage_rate sclass if yr == 1890 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1890") graphregion(color(white))   xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("") legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) note("N for each threshold: 613296 (0.75), 646520 (0.85), 631489 (0.95)")
graph save rate_1890, replace

twoway 	(connected linkage_rate sclass if yr == 1900 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected linkage_rate sclass if yr == 1900 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected linkage_rate sclass if yr == 1900 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1900") graphregion(color(white))   xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("") legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) note("N for each threshold: 735615 (0.75), 776838 (0.85), 764689 (0.95)")
graph save rate_1900, replace

twoway 	(connected linkage_rate sclass if yr == 1910 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected linkage_rate sclass if yr == 1910 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected linkage_rate sclass if yr == 1910 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1910") graphregion(color(white))   xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("") legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) note("N for each threshold: 819477 (0.75), 859416 (0.85), 853111 (0.95)")
graph save rate_1910, replace

*Figure A3

graph combine rate_1880.gph rate_1890.gph rate_1900.gph rate_1910.gph , iscale(0.5)


use threshold_values, clear

rename socialclass sclass 
rename year yr
keep yr sclass distribution_075 distribution_085 distribution_095
reshape long distribution_, i(yr sclass) j(threshold) string

	replace threshold = "0.75" if threshold == "075"
	replace threshold = "0.85" if threshold == "085"
	replace threshold = "0.95" if threshold == "095"

	gen thresh_n = 1 if threshold == "0.75"
	replace thresh_n = 2 if threshold == "0.85"
	replace thresh_n = 3 if threshold == "0.95"

	label define class_lbl 1 "Higher WC" 2 "Lower WC" 3 "Skilled" ///
		4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A"
	label values sclass class_lbl

	rename distribution_ class_share
	
/*	
	twoway 	(connected class_share sclass if yr == 1880 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected class_share sclass if yr == 1880 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected class_share sclass if yr == 1880 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1880") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("")
graph save share_1880, replace


		twoway 	(connected class_share sclass if yr == 1890 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected class_share sclass if yr == 1890 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected class_share sclass if yr == 1890 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1890") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("")
graph save share_1890, replace

	twoway 	(connected class_share sclass if yr == 1900 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected class_share sclass if yr == 1900 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected class_share sclass if yr == 1900 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1900") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("")
graph save share_1900, replace

	twoway 	(connected class_share sclass if yr == 1910 & thresh_n == 1, lcolor("24 95 165") lwidth(thin) lpattern(solid) mcolor("24 95 165") msymbol(circle) msize(small)) (connected class_share sclass if yr == 1910 & thresh_n == 2, lcolor("216 90 48") lwidth(medthick) lpattern(solid) mcolor("216 90 48") msymbol(square) msize(small)) (connected class_share sclass if yr == 1910 & thresh_n == 3, lcolor("29 158 117") lwidth(thin) lpattern(dash) mcolor("29 158 117") msymbol(triangle) msize(small)), title("1910") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Linkage rate") xtitle("")
graph save share_1910, replace

	
	graph combine share_1880.gph share_1890.gph share_1900.gph share_1910.gph , iscale(0.5)
*/
	
	
	
	gen sclass_75  = sclass - 0.25
gen sclass_85  = sclass
gen sclass_95  = sclass + 0.25
	
	
twoway         (bar class_share sclass_75 if yr == 1880& thresh_n == 1, ///
            barwidth(0.25) fcolor("24 95 165"80) lcolor("24 95 165") lwidth(vthin)) ///
        (bar class_share sclass_85 if yr == 1880 & thresh_n == 2, ///
            barwidth(0.25) fcolor("216 90 48"80) lcolor("216 90 48") lwidth(vthin)) ///
        (bar class_share sclass_95 if yr == 1880 & thresh_n == 3, ///
            barwidth(0.25) fcolor("29 158 117"80) lcolor("29 158 117") lwidth(vthin)), title("1880") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Share") xtitle("")
graph save share_1880, replace


twoway         (bar class_share sclass_75 if yr == 1890& thresh_n == 1, ///
            barwidth(0.25) fcolor("24 95 165"80) lcolor("24 95 165") lwidth(vthin)) ///
        (bar class_share sclass_85 if yr == 1890 & thresh_n == 2, ///
            barwidth(0.25) fcolor("216 90 48"80) lcolor("216 90 48") lwidth(vthin)) ///
        (bar class_share sclass_95 if yr == 1890 & thresh_n == 3, ///
            barwidth(0.25) fcolor("29 158 117"80) lcolor("29 158 117") lwidth(vthin)), title("1890") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Share") xtitle("")
			graph save share_1890, replace

twoway         (bar class_share sclass_75 if yr == 1900& thresh_n == 1, ///
            barwidth(0.25) fcolor("24 95 165"80) lcolor("24 95 165") lwidth(vthin)) ///
        (bar class_share sclass_85 if yr == 1900 & thresh_n == 2, ///
            barwidth(0.25) fcolor("216 90 48"80) lcolor("216 90 48") lwidth(vthin)) ///
        (bar class_share sclass_95 if yr == 1900 & thresh_n == 3, ///
            barwidth(0.25) fcolor("29 158 117"80) lcolor("29 158 117") lwidth(vthin)), title("1900") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Share") xtitle("")

			graph save share_1900, replace

twoway         (bar class_share sclass_75 if yr == 1910& thresh_n == 1, ///
            barwidth(0.25) fcolor("24 95 165"80) lcolor("24 95 165") lwidth(vthin)) ///
        (bar class_share sclass_85 if yr == 1910 & thresh_n == 2, ///
            barwidth(0.25) fcolor("216 90 48"80) lcolor("216 90 48") lwidth(vthin)) ///
        (bar class_share sclass_95 if yr == 1910 & thresh_n == 3, ///
            barwidth(0.25) fcolor("29 158 117"80) lcolor("29 158 117") lwidth(vthin)), title("1910") graphregion(color(white))  legend(order(1 "0.75" 2 "0.85" 3 "0.95") rows(1)) xlabel(1 "Higher WC" 2 "Lower WC" 3 "Skilled" 4 "Farmer" 5 "Lower-skilled" 6 "Unskilled" 7 "N/A") ytitle("Share") xtitle("")
			graph save share_1910, replace

*Figure A4	
			
	graph combine share_1880.gph share_1890.gph share_1900.gph share_1910.gph , iscale(0.45)
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	







