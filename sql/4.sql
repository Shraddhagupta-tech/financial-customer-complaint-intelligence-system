-- Business objective: Evaluate how effectively our company handles customer complaints.
-- 19. What percentage of complaints receive a response within the expected timeframe?
select round((count(case when r.timely_response=True then 1 end)*100.00/count(*)),2) as timely_response_percentage
from complaints c 
join responses r on c.id=r.complaint_id
select * from responses

-- 20. Which products have the poorest timely response performance?
select p.name as product_name, count(case when r.timely_response=True then 1 end) as timely_response_count, count(*) as total_complaints, round((count(case when r.timely_response=True then 1 end)*100.00/count(*)),2) as timely_response_percentage
from complaints c 
join products p on c.product_id=p.id 
join responses r on r.complaint_id=c.id  
group by p.id,p.name
order by timely_response_percentage asc

-- 21. Which complaint issues are most likely to receive untimely responses?
select i.name as issue_name, count(case when r.timely_response=False then 1 end) as untimely_response_count, count(*) as total_complaints, round((count(case when r.timely_response=False then 1 end)*100.00/count(*)),2) as untimely_response_percentage
from complaints c 
join issues i on c.issue_id=i.id 
join responses r on r.complaint_id=c.id  
group by i.id,i.name
order by timely_response_percentage desc

-- 22. How has our timely response rate changed over time?
select extract(year from c.date_received) as complaint_year, count(*) as total_complaints, count(case when r.timely_response=True then 1 end) as timely_response_count, round((count(case when r.timely_response=True then 1 end)*100.00/count(*)),2) as timely_response_rate
from complaints c 
join responses r on c.id=r.complaint_id
group by extract(year from c.date_received)
order by complaint_year desc 


-- 23. Is there a relationship between complaint volume and untimely response rates?
with yealy_data as(
select extract(year from c.date_received) as complaint_year,count(*) as total_complaints, round((count(case when r.timely_response=False then 1 end)*100.00/count(*)),2) as untimely_response_rate
from complaints c 
join responses r on c.id=r.complaint_id
group by extract(year from c.date_received)
)
select corr(total_complaints,untimley_response_rate) as complaint_volume_response_rate_correlation
from yearly_data

-- 24. Which complaint categories should our customer support department prioritize to improve response performance?
select p.name as product_name,sp.name as subproduct_name, i.name as issue_name, si.name as subissue_name, count(case when r.timely_response=False then 1 end) as untimely_response_count , round((count(case when r.timely_response=False then 1 end)*100.00/count(*)),2) as untimely_response_rate
from complaints c 
join responses r on c.id=r.complaint_id
from complaints c
join responses r on r.complaint_id=c.id  
join products p on c.product_id=p.id 
join issues i on c.issue_id=i.id
left join subproducts sp on c.subproduct_id = sp.id
left join subissues si on si.id=c.subissue_id 
group by p.id,i.id,sp.id,si.id
having count(case when r.timely_response=False then 1 end)>0
order by untimely_response_count desc


