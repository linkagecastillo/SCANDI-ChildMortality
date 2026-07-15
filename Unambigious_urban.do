******************************************************************************
**For figures A8, A9 and Table A5

****First we obtain the share of working age men in farming 

use 1880_census, clear
keep if age>=20&age<=60
keep if sex==1
rename phidse hhidse 
merge 1:1 pidse year using census_person_occupations, nogen keep(3) 
keep parse pidse urban year parse hisclass

save unambigious_test, replace

use 1890_census, clear
keep if age>=20&age<=60
keep if sex==1
rename phidse hhidse 
merge 1:1 pidse year using census_person_occupations, nogen keep(3) 
keep parse pidse urban year parse hisclass

append using unambigious_test
save unambigious_test, replace

use 1900_census, clear
keep if age>=20&age<=60
keep if sex==1
rename phidse hhidse 
merge 1:1 pidse year using census_person_occupations, nogen keep(3) 
keep parse pidse urban year parse hisclass

append using unambigious_test
save unambigious_test, replace

use 1910_census, clear
keep if age>=20&age<=60
keep if sex==1
rename phidse hhidse 
merge 1:1 pidse year using census_person_occupations, nogen keep(3) 
keep parse pidse urban year parse hisclass

append using unambigious_test
save unambigious_test, replace

use unambigious_test, clear

*we classify those in farming using hisclass
gen farming=hisclass==8
*we only keep rural parishes
keep if urban==1

collapse (mean) farming= farming , by(parse year)

save farming_perc, replace
*Now we perform a visual inspection of the parishes according to several thresholds

*rural parishes: 

use farming_perc, clear
*we determine 50% is an appropriate threshold
gen rural_unambiguous=(farming>=0.5)

keep rural_unambiguous parse 
duplicates drop

save parish_unambiguous, replace

*urban parishes: manually selected. We create a file with all the parishes classified as urban in the household census 

use 1880_hh, clear
keep hhidse year urban 
keep if urban==2
duplicates drop
save cities, replace 

use 1890_hh, clear
keep hhidse year urban
keep if urban==2
duplicates drop
append using cities
save cities, replace 

use 1900_hh, clear
keep hhidse year urban
keep if urban==2
duplicates drop
append using cities
save cities, replace 

use 1910_hh, clear
keep hhidse year urban
keep if urban==2
duplicates drop

append using cities
duplicates drop
save cities, replace 

*We have selected these parishes following the excel file Urban_parishes
gen urban_unambiguous=1 if inrange(parse, 018000008, 018019000) | inrange(parse, 058101997, 058101999)  | inrange(parse, 068002000, 068002002)  | inrange(parse, 088001997, 088001999)  | inrange(parse, 108001996, 108001999) | inrange(parse, 128000017, 128006001)  | inrange(parse, 128101982, 128101999)  | inrange(parse, 148001990, 148001999)  | inrange(parse, 148007000, 148016000)  | inrange(parse, 218000998, 218002000) | inlist(parse, 128100005, 128101000, 128101002, 128102000, 128104000, 58100002, 58101000, 58102000, 58103000, 108000027, 108001000, 108001001, 88000002, 88001000, 88001001, 88001003, 128300003, 128301000, 128301999, 128302000, 148000002, 148001000, 148004004, 148004005, 148019000, 148025000, 148033000, 148033001, 188000004, 188001000, 188001001, 188002000, 38000003, 38001000, 38001999, 38002000, 68000002, 68001000, 68001001, 68001999, 68002999, 218000005, 218001000, 218001001)

*we append the rural unambiguous parishes
append using parish_unambiguous
keep if urban_unambiguous==1|rural_unambiguous==1
*create an indicator for both rural and urban unambiguous parishes
gen unambiguous=1
save unambiguous_parishes, replace

use dataset, clear
keep if _merge==3 

merge m:1 parse using unambiguous_parishes, keepusing(unambiguous) keep(1 3) nogen

keep if unambiguous==1

*same analyses as with the main specification

foreach x in 1880 1890 1900 1910  {	
	display `x'

quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using sentivity_v22.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 


quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using sentivity_v22.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 


quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using sentivity_v22.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 

}


