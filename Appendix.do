
***Appendix 

*Figure A5

use dataset_SR, clear

*collapsing white collar occupations to avoid small number cells
replace hisclass_cat = 1 if hisclass==1 | hisclass==2 | hisclass==3 | hisclass==4  | hisclass==5

gen female=sex-1 
drop if female>1

collapse (sum) girls = female (count) population= female, by(year hisclass_cat urban)

gen ln_ratio=ln(girls)-ln(population-girls)

twoway (line ln_ratio year if hisclass_cat==1, lcolor(navy)) (line ln_ratio year if hisclass_cat==3, lcolor(gold)) (line ln_ratio year if hisclass_cat==4, lcolor(green)) (line ln_ratio year if hisclass_cat==5, lcolor(orange)) (line ln_ratio year if hisclass_cat==6, lcolor(cranberry)) , legend(pos(6) rows(1)) 


*Figure A6

use dataset, clear
keep if _merge==3

foreach x in 1880 1890 1900 1910  {	

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
margins hisclass_cat, post

}

*Figure A7


use dataset, clear
keep if _merge==3


foreach x in 1880 1890 1900 1910  {	

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
margins hisclass_cat, post

nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 

}

******************************************************************************

*Table A2

use dataset, clear
keep if _merge==3

*logit regression, no change in the specification otherwise
foreach x in 1880 1890 1900 1910  {	


quietly logit dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A2.xlsx, dec(3)   append label ctitle("`x'")

quietly logit dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A2.xlsx, dec(3)   append label ctitle("`x'")

quietly logit dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A2.xlsx, dec(3)   append label ctitle("`x'")

}


*Table A3, A4, A5

****First the progressive addition of controls, for the full sample, for rural areas and for urban areas. 
foreach x in 1880 1890 1900 1910  {	

display `x'

quietly reg dead i.urban i.age i.sex if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead ib6.hisclass_cat i.age i.sex if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.age i.sex if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ mom_works i.age i.sex if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

*county fixed effects
quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex i.countyse if year==`x'
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

display "Rural"

quietly reg dead i.urban i.age i.sex if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead ib6.hisclass_cat i.age i.sex if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.age i.sex if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

*county fixed effects
quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex i.countyse if year==`x'&urban==1
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

display "Urban"


quietly reg dead i.urban i.age i.sex if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead ib6.hisclass_cat i.age i.sex if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.age i.sex if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

*county fixed effects
quietly reg dead i.urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex i.countyse if year==`x'&urban==2
outreg2 using A3_A5.xlsx, dec(3)   append label ctitle("`x'")

}

****Table A7-A10

foreach x in 1880 1890 1900 1910  {	

display `x'

preserve 
keep if sex==1
display "Boys"

quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
restore 

preserve 
keep if sex==2
display "Girls"

quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
restore 

preserve 
keep if age_cat==0
display "Ages 1-4"

quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
restore 

preserve 
keep if age_cat==1
display "Ages 5-9"
quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A7_A10.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
restore 

}


**Table A11


use dataset, clear
keep if _merge==3 

preserve
display "Removing 1yo"


foreach x in 1880 1890 1900 1910  {	

display `x'
*We remove one year olds
drop if age==1

quietly reg dead urban ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'
outreg2 using A11.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
outreg2 using A11.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
outreg2 using A11.xlsx, dec(3)   append label ctitle("`x'")
margins hisclass_cat, post
}
restore 

