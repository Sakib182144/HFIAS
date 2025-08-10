************************************ Household Food Insecurity Access Scale****************************************

*use "Dataset Path"

replace Q1a=0 if Q1==0
replace Q2a=0 if Q2==0
replace Q3a=0 if Q3==0
replace Q4a=0 if Q4==0
replace Q5a=0 if Q5==0
replace Q6a=0 if Q6==0
replace Q7a=0 if Q7==0
replace Q8a=0 if Q8==0
replace Q9a=0 if Q9==0

gen HFIAS = 1 if ((Q1a==0 | Q1a==1) & Q2==0
& Q3==0 & Q4==0 & Q5==0 & Q6==0 & Q7==0
& Q8==0 & Q9==0)

replace HFIAS = 2 if ((Q1a==2 | Q1a==3 | Q2a==1 |
Q2a==2 | Q2a==3 | Q3a==1 | Q4a==1) & Q5==0 &
Q6==0 & Q7==0 & Q8==0 & Q9==0)

replace HFIAS = 3 if ((Q3a==2 | Q3a==3 | Q4a==2 |
Q4a==3 | Q5a==1 | Q5a==2 | Q6a==1 | Q6a==2) &
Q7==0 & Q8==0 & Q9==0)

replace HFIAS = 4 if (Q5a==3 | Q6a==3 | Q7a==1 |
Q7a==2 | Q7a==3 | Q8a==1 | Q8a==2 | Q8a==3 |
Q9a==1 | Q9a==2 | Q9a==3)


la var HFIAS "Household Food Insecurity Access Scale"

la de HFIAS 1 "Secure" 2 "Mildly Food Insecure" 3 "Moderately Food Insecure" 4 "Severely Food Insecure", replace

la val HFIAS HFIAS
