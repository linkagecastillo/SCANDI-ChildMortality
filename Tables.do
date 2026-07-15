

use dataset, clear

*Table 1

bysort year: sum age
tab sex year, column
tab hisclass_cat year, column
tab urban year, column
tab pres_parents year, column
tab father_mig year, column
tab mother_mig year, column
tab sibship_size year, column
tab mom_works year, column

keep if _merge==3

bysort year: sum age
tab sex year, column
tab hisclass_cat year, column
tab urban year, column
tab pres_parents year, column
tab father_mig year, column
tab mother_mig year, column
tab sibship_size year, column
tab mom_works year, column
tab dead year, column

*Table 2

tab dead year if urban==1, column
tab dead year if urban==2, column
tab dead year if hisclass_cat==1, column
tab dead year if hisclass_cat==2, column
tab dead year if hisclass_cat==3, column
tab dead year if hisclass_cat==4, column
tab dead year if hisclass_cat==5, column
tab dead year if hisclass_cat==6, column
tab dead year if hisclass_cat==7, column
tab dead year if age_cat==0, column
tab dead year if age_cat==1, column
tab dead year if sex==1, column
tab dead year if sex==2, column


