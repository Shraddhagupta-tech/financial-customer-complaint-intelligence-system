-- Business objective: Discover the root causes of customer dissatisfaction.
 -- 13. What are the most frequently reported complaint issues?
select i.name as issue_name,
       count(*) as complaint_count
from complaints c
join issues i on c.issue_id=i.id
group by i.name,
         i.id
order by complaint_count desc 

-- 14. Which sub-issues contribute the most to complaints within each financial product?
with complaint_counts_table as
    (select p.name as product_name,
            s.name as subissue_name,
            count(*) as complaints_count
     from complaints c
     join products p on p.id=c.product_id
     left join subissues s on c.subissue_id=s.id
     group by p.id,
              p.name,
              s.id,
              s.name),
     ranked as
    (select *,
            row_number() over (partition by product_name
                               order by complaints_count desc) as rn
     from complaint_counts_table)
select product_name,
       subissue_name,
       complaints_count
from ranked
where rn=1
order by complaints_count desc 

-- 15. Which complaint issues are increasing over time?
with yearly_complaints as (
    select i.name as issue_name, extract(year from date_received) as complaint_year, count(*) as total_complaints
    from complaints c 
    join issues i on i.id=c.issue_id
    group by i.id,i.name,complaint_year
),
growth as (
    select issue_name,complaint_year, total_complaints, lag(total_complaints) over (partition by issue_name order by complaint_year) as previous_year_complaints
    from yearly_complaints
    )
select issue_name, complaint_year, total_complaints,previous_year_complaints, round(((total_complaints-previous_year_complaints)*100.00/nullif(previous_year_complaints,0)),2) as growth_percentage
from growth
where previous_year_complaints is not null and total_complaints-previous_year_complaints
order by growth_percentage

-- 16. Which issues have the highest untimely response rates?
select i.name as issue_name,
       count(case
                 when r.timely_response=False then 1
             end) as untimely_response_count,
       count(*) as total_complaints,
       round((count(case
                        when r.timely_response=False then 1
                    end)*100.00/count(*)),2) as untimely_response_percentage
from complaints c
join issues i on c.issue_id=i.id
join responses r on c.id=r.complaint_id
group by i.id,
         i.name
order by untimely_response_percentage desc,
         untimely_response_count desc 
         
-- 17. Are there specific complaint issues that repeatedly occur within particular products?
select p.name as prodeuct_name,
       i.name as issue_name,
       count(*) as complaints_count
from complaints c
join products p on c.product_id = p.id
join issues i on i.id=c.issue_id
group by p.id,
         p.name,
         i.id,
         i.name
having count(*)>1
order by complaints_count desc

-- 18. Which recurring complaint patterns suggest a potential operational or process failure?
select p.name as product_name,sp.name as subproduct_name, i.name as issue_name, si.name as subissue_name, count(*) as total_complaints
from complaints c 
join products p on p.id = c.product_id
join issues i on i.id = c.issue_id
left join subproducts sp on sp.id = c.subproduct_id
left join subissues si on si.id = c.subissue_id
group by p.id,i.id,sp.id,si.id
order by total_complaints desc

