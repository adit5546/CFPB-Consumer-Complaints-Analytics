use complaint;
-- Exploratory Data Anlysis
select * from cfpb limit 10;
-- Quantitative Analysis
-- TOTAL NUMBER OF COMPLAINTS
select count(*) as total_complaints from cfpb;

-- 196835

-- no of products on which complaints registered
select count(distinct(product)) from cfpb;   
-- 11 products

-- complaints registered on products
select Distinct(product) from cfpb;

-- top 15 states with highest no of registered complaints
select state,count(*) as complaints_registered 
from cfpb group by state order by complaints_registered desc limit 15;

-- list of products and number of registered complaints under them
select product , count(*) as complaints from cfpb
group by product order by complaints desc;
-- credit card , Credit reporting or other personal consumer reports,complaintsChecking or savings account,debt collect has highest complaints

-- list of companies and number of complaints registered
select company, count(*) as complaints from cfpb
group by Company
order by complaints desc;

-- complaints registered on companies on yearly bases 
select company,count(*) as complaints ,year(Date_recieved) as Year
from cfpb 
group by Year, company 
order by complaints desc,Year desc;

-- in 2025 'CAPITAL ONE FINANCIAL CORPORATION', JPMORGAN CHASE & CO.,CITIBANK, N.A.WELLS FARGO & COMPANY has highest complaint
-- in 2026 
-- products complaints on yearly basis

select product, count(*) as complaint , year(date_recieved) as Year from cfpb
group by Year , product 
order by Year asc, complaint desc;

-- in 2025 Credit card,Credit reporting or other personal consumer reports,Checking or savings account,Debt collection has the highest registered cases
-- in 2026 Credit card,Checking or savings account,Credit reporting or other personal consumer reports has the highest compalaints 

-- now focusing on american express
-- from currunt analysis we can say that american express has very less complaints registered as compaired to its fellow competetor

-- amex highest complaints carrying products in year 2025 and 2026
-- 2025

select product, count(*) as complaints from cfpb
where company= 'AMERICAN EXPRESS COMPANY' and year(Date_recieved)=2025
group by product
order by complaints desc;

-- in 2025 Credit card,Credit reporting or other personal consumer reports, Prepaid card,Debt collection were major contributor of complaints

-- 2026
select product, count(*) as complaints from cfpb
where company= 'AMERICAN EXPRESS COMPANY' and year(Date_recieved)=2026
group by product
order by complaints desc;

-- Credit card - 4714,Credit reporting or other personal consumer reports-2938,Prepaid card-1290,Debt collection-1206
-- still these three are the highest contributor 

-- status of 2026 from 2025
WITH Amex_2025 AS (
select product, date_format(Date_recieved,'%b') as Month,count(*) as complaints from cfpb
where company= 'AMERICAN EXPRESS COMPANY' and year(Date_recieved)=2025 and date_format(Date_recieved,'%b') in ('Jan', 'Feb','Mar')
group by product,Month
),
Amex_2026 as(select product, date_format(Date_recieved,'%b') as Month, count(*) as complaints from cfpb
where company= 'AMERICAN EXPRESS COMPANY' and year(Date_recieved)=2026 and date_format(Date_recieved,'%b') in ('Jan', 'Feb','Mar')
group by product,Month
)
select Amex_2025.product,Amex_2025.Month,(Amex_2025.complaints-Amex_2026.complaints) as camplaint_difference,
case when (Amex_2025.complaints-Amex_2026.complaints) >0 THEN "improvement" ELSE "No Improvement" END AS complaint_status
from Amex_2025 join Amex_2026 on Amex_2025.product=Amex_2026.product and Amex_2025.Month=Amex_2026.Month;

-- improvement in product Credit reporting or other personal consumer reports,Prepaid card,Credit reporting or other personal consumer reports

-- no or negative improvement is there in Credit card,Debt collection,Checking or savings account,Money transfer, virtual currency, or money service,Payday loan, title loan, personal loan, or advance loan,Debt collection,Credit card

-- In which state amex has improvement or no improvement by product 
-- year 2025
select state,count(*) as complaints from cfpb
where year(Date_recieved)=2025
group by state
order by complaints desc;

-- highest complaints CA,FL,TX,NY,GA,IL,NJ above 5000
-- 2026
select state,count(*) as complaints from cfpb
where year(Date_recieved)=2026
group by state
order by complaints desc;

-- CA,FL,TX,NY,GA is having the higher in 3 months

with Amex_state_2025 AS (select state,count(*) as complaints,date_format(Date_recieved,'%b') as Month from cfpb
where year(Date_recieved)=2025 and date_format(Date_recieved,'%b') in ('Jan','Feb','Mar')
group by state,Month
),
Amex_state_2026 As (select state,count(*) as complaints ,date_format(Date_recieved,'%b') as Month from cfpb
where year(Date_recieved)=2026 and date_format(Date_recieved,'%b') in ('Jan','Feb','Mar')
group by state,Month
)
select Amex_state_2025.state,(Amex_state_2025.complaints-Amex_state_2026.complaints) as State_yearly_complaint_difference,
Case when (Amex_state_2025.complaints-Amex_state_2026.complaints)>0 Then 'improvement' ELSE 'no improvement'
END AS state_complaint_status
from Amex_state_2025 join Amex_state_2026 on Amex_state_2025.state=Amex_state_2026.state and Amex_state_2025.Month=Amex_state_2026.Month
order by state_yearly_complaint_difference desc;

select state,count(*) as complaints,date_format(Date_recieved,'%b') as Month from cfpb
where year(Date_recieved)=2025 and date_format(Date_recieved,'%b') in ('Jan','Feb','Mar')
group by state,Month;

select state,count(*) as complaints ,date_format(Date_recieved,'%b') as Month from cfpb
where year(Date_recieved)=2026 and date_format(Date_recieved,'%b') in ('Jan','Feb','Mar')
group by state,Month;

-- state where amex has improved TX NY,IL,MD,GA,PA,LA,VA,NC,NJ
-- state needing lots of attention and improvement OH WA,WY,NC,NJ,NJ,SC,NY,NY,CA,FL,TX,FL,TX,CA,CA

-- NOW QUALITATIVE ANALYSIS
select * from cfpb;

select complaint_Id,product,sub_product,issue,sub_issue,company_public_response,company,submitted_via,company_consumer_response,Time_response from cfpb limit 5;

select product,sub_product,count(*) as complaints from cfpb
group by product,sub_product
having count(*) >2000=1
order by count(*)desc;


# product, sub_product, complaints
-- 'Credit card', 'General-purpose credit card or charge card', '54471'
-- 'Credit reporting or other personal consumer reports', 'Credit reporting', '47777'
-- 'Checking or savings account', 'Checking account', '40370'
-- 'Debt collection', 'I do not know', '12003'
-- 'Credit card', 'Store credit card', '7629'
-- 'Debt collection', 'Credit card debt', '7087'
-- 'Checking or savings account', 'Savings account', '3961'
-- 'Money transfer, virtual currency, or money service', 'Domestic (US) money transfer', '3790'
-- 'Vehicle loan or lease', 'Loan', '2902'
-- 'Checking or savings account', 'Other banking product or service', '2860'
-- 'Mortgage', 'Conventional home mortgage', '2215'

select product,sub_product,count(*) as complaints from cfpb
where company="AMERICAN EXPRESS COMPANY"
group by product,sub_product
having count(*)>500
order by count(*)desc;

select sub_product,issue ,count(*) as complaints from cfpb
group by sub_product,issue
having count(*)
order by count(*)desc;

# sub_product, issue, complaints
-- 'Checking account', 'Managing an account', '24022'
-- 'Credit reporting', 'Incorrect information on your report', '23866'
-- 'General-purpose credit card or charge card', 'Problem with a purchase shown on your statement', '17122'
-- 'Credit reporting', 'Improper use of your report', '14815'
-- 'Credit reporting', 'Problem with a company\'s investigation into an existing problem', '8002'
-- 'General-purpose credit card or charge card', 'Other features, terms, or problems', '7528'
-- 'I do not know', 'Took or threatened to take negative or legal action', '7054'
-- 'General-purpose credit card or charge card', 'Getting a credit card', '5721'
-- 'Checking account', 'Closing an account', '5473'
-- 'General-purpose credit card or charge card', 'Fees or interest', '5337'
-- 'Checking account', 'Problem with a lender or other company charging your account', '4949'
-- 'General-purpose credit card or charge card', 'Closing your account', '4795'
-- 'Credit card debt', 'Attempts to collect debt not owed', '3251'
-- 'General-purpose credit card or charge card', 'Problem when making payments', '3132'
-- 'I do not know', 'Attempts to collect debt not owed', '2983'
-- 'Checking account', 'Opening an account', '2972'
-- 'General-purpose credit card or charge card', 'Advertising and marketing, including promotional offers', '2813'
-- 'General-purpose credit card or charge card', 'Incorrect information on your report', '2758'
-- 'Checking account', 'Problem caused by your funds being low', '2708'
-- 'Savings account', 'Managing an account', '2618'
-- 'General-purpose credit card or charge card', 'Trouble using your card', '2550'

-- Amex response major contributing issue
select sub_product,issue ,count(*) as complaints from cfpb
where company="AMERICAN EXPRESS COMPANY"
group by sub_product,issue
having count(*)>300
order by count(*) desc,sub_product asc;

# sub_product, issue, complaints
-- 'Credit reporting', 'Incorrect information on your report', '1965'
-- 'General-purpose credit card or charge card', 'Problem with a purchase shown on your statement', '1782'
-- 'General-purpose credit card or charge card', 'Other features, terms, or problems', '990'
-- 'Credit reporting', 'Improper use of your report', '954'
-- 'General-purpose prepaid card', 'Trouble using the card', '850'
-- 'I do not know', 'Took or threatened to take negative or legal action', '723'
-- 'Credit reporting', 'Problem with a company\'s investigation into an existing problem', '643'
-- 'General-purpose credit card or charge card', 'Fees or interest', '627'

select company,company_public_response,count(*) as response_count from cfpb
group by company,company_public_response
having response_count>300
order by response_count desc;

select company,Time_response,count(*) as response_count from cfpb
group by company,Time_response
order by response_count desc,company asc;

select company,Time_response,count(*) as response_count from cfpb
where company="AMERICAN EXPRESS COMPANY"
group by company,Time_response
order by response_count desc,company asc;

# company, Time_response, response_count
-- AMERICAN EXPRESS COMPANY, Yes, 13527
-- AMERICAN EXPRESS COMPANY, No, 138

-- DEVICES USED FOR THE COMPLAINED registration
select submitted_via, count(*) as complaints
from cfpb
group by submitted_via
order by complaints;
-- American express
select submitted_via, count(*) as complaints
from cfpb
where company="AMERICAN EXPRESS COMPANY"
group by submitted_via
order by complaints;

# submitted_via, complaints
-- Postal mail, 82
-- Phone, 151
-- Referral, 375
-- Web, 13057

-- how are web applicant and complaint distribution in sub products
select sub_product,issue,Submitted_via,count(*) as complaints from cfpb
where company="AMERICAN EXPRESS COMPANY"
group by sub_product,issue,Submitted_via
having count(*)>300
order by count(*) desc,sub_product asc;

-- distribution of complaint on company by their respose
select company,company_public_response,count(*) as complaints from cfpb
group by  company,company_public_response 
order by complaints desc;
-- distribution of complaint on American express by their respose
select company,company_public_response,count(*) as complaints from cfpb
where company='AMERICAN EXPRESS COMPANY'
group by  company,company_public_response 
order by complaints desc;