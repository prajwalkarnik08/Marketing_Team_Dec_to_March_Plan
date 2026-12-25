
############################
set sql_safe_updates = 0;
 update sakila.dec_to_march_nutrition
 set _Region_ = "R_YAVATMAL"
 where _Territory_ = "T_RALEGAON";
 
 set sql_safe_updates = 1;
#############################

###############################
use sakila;
select
_Region_,
_Territory_,
sum(dec_march_amt_s),
sum(dec_march_amt_n),
sum(dec_march_amt_s) + sum(dec_march_amt_n) as total_seed_nutri_amt
from
(select _Region_,  
_Territory_,
_Dec_2026_to_March_2027__Amt__ as dec_march_amt_s,
0 as dec_march_amt_n
from sakila.dec_to_march_seed

union all

select _Region_,  
_Territory_,
0 as dec_march_amt_s,
_Dec_2026_to_March_2027__Amt__ as dec_march_amt_n
from sakila.dec_to_march_nutrition) as combined_data
group by _Region_,
_Territory_;
##################################