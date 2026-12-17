-- Business objective: Identify which financial products create the most customer dissatisfaction.

-- 7. Which financial products generate the highest number of customer complaints?
select p.name as product_name, count(*) as complaints_count
from complaints c 
join products p 
on c.product_id = p.id
group by p.name,p.id
order by complaints_count desc 

-- 8. What percentage of total complaints does each product contribute?
select p.name as product_name,round(count(*)*100.00/(select count(*) from complaints),2) as complaint_percentage
from complaints c
join products p
on c.product_id = p.id
group by p.id,p.name
order by complaint_percentage desc 

-- 9. Which products have experienced the fastest growth in complaints over time?
with yearly_complaints as (
    select p.name as product_name ,extract(year from c.date_received) as complaint_year, count(*) as total_complaints
    from complaints c join products p
    on c.product_id = p.id
    group by p.name, complaint_year
),
growth as (
    select product_name, complaint_year,total_complaints,lag(total_complaints) over(partition by product_name order by complaint_year) as previous_year_complaints
    from yearly_complaints
)
select product_name,complaint_year,total_complaints,previous_year_complaints, round(((total_complaints-previous_year_complaints)*100.00/nullif(previous_year_complaints,0)),2) as growth_percentage
from growth
where previous_year_complaints is not null
order by growth_percentage desc

-- 10. Which financial products have the highest untimely response rates?
select p.name, count(*) as total_complaints, count(when r.timely_response=False then 1 end ) as untimely_response_rate
from complaints c 
join products p on c.product_id=p.id
join responses r on r.complaint_id=c.id 
group by p.id, p.name 
order by untimely_response_rate

-- 11. Are certain products consistently generating more complaints than others?
with yearly_complaints as (
    select p.name as product_name ,extract(year from c.date_received) as complaint_year, count(*) as total_complaints
    from complaints c join products p
    on c.product_id = p.id
    group by p.name, complaint_year
)
select product_name, count(*) as years_with_complaints, round((avg(total_complaints)),2) as avg_yearly_complaints, min(total_complaints) as min_yearly_complaints, max(total_complaints) as max_yearly_complaints
from yearly_complaints 
group by product_name
order by avg_yearly_complaints desc

-- 12. Which products should management prioritize for customer experience improvements?
select p.name as product_name, count(*) as complaints_count, round((count(*)*100.00/(select count(*) from complaints)),2) as complaint_percentage
from complaints c 
join products p on p.id=c.product_id 
group by p.id,p.name
order by complaint_percentage desc 


