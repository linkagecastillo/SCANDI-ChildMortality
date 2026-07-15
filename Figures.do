

*******************************************************************************
*Figure 3

use dataset_SR, clear

*collapsing white collar occupations to avoid small number cells
replace hisclass_cat = 1 if hisclass==1 | hisclass==2 | hisclass==3 | hisclass==4  | hisclass==5

*create a dummy for girls
gen female=sex-1 
*some observations have missing or incorrect sex 
drop if female>1

*we get the number of girls and the total number of children by year, social class and urban residence
collapse (sum) girls = female (count) population= female, by(year hisclass_cat urban)

preserve
keep if urban==1
*we get the ratio ln(F/M)
gen ln_ratio=ln(girls)-ln(population-girls)

twoway (line ln_ratio year if hisclass_cat==1, lcolor(navy)) (line ln_ratio year if hisclass_cat==3, lcolor(gold)) (line ln_ratio year if hisclass_cat==4, lcolor(green)) (line ln_ratio year if hisclass_cat==5, lcolor(orange)) (line ln_ratio year if hisclass_cat==6, lcolor(cranberry)) , legend(pos(6) rows(1)) 
restore


preserve
keep if urban==2
gen ln_ratio=ln(girls)-ln(population-girls)

twoway (line ln_ratio year if hisclass_cat==1, lcolor(navy)) (line ln_ratio year if hisclass_cat==3, lcolor(gold))  (line ln_ratio year if hisclass_cat==5, lcolor(orange)) (line ln_ratio year if hisclass_cat==6, lcolor(cranberry)) , legend(pos(6) rows(1)) 
restore

***********************************************************************************
*Figure 4

cd "\\micro.intra\Projekt\P1341$\P1341_Gem\MarcosC\Census"

use dataset, clear
*we can only perform the analyses to the linked dataset
keep if _merge==3


foreach x in 1880 1890 1900 1910  {	

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
margins hisclass_cat, post
quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
margins hisclass_cat, post

}

*Figure 5
*The readme document expands on how nlcom is used

cd "\\micro.intra\Projekt\P1341$\P1341_Gem\MarcosC\Census"

use dataset, clear
keep if _merge==3


foreach x in 1880 1890 1900 1910  {	

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==1
margins hisclass_cat, post

nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 

quietly reg dead  ib6.hisclass_cat i.sibship_size ib2.pres_ i.father_mig i.mother_mig mom_works i.age i.sex if year==`x'&urban==2
margins hisclass_cat, post

nlcom (R_1vs6: _b[1.hisclass_cat]/_b[6.hisclass_cat]) (R_2vs6: _b[2.hisclass_cat]/_b[6.hisclass_cat]) (R_3vs6: _b[3.hisclass_cat]/_b[6.hisclass_cat]) (R_4vs6: _b[4.hisclass_cat]/_b[6.hisclass_cat]) (R_5vs6: _b[5.hisclass_cat]/_b[6.hisclass_cat]) 

}



