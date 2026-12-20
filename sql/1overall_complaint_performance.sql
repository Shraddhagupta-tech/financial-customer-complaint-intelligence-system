-- Business objective: Understand the scale of our customer experience problem.

-- 1. How many total complaints have been received by our company?
SELECT COUNT(*) as total_complaints
FROM complaints

-- 2. How has our complaint volume changed month over month and year over year?
WITH monthly_complaints AS (
    SELECT
        DATE_TRUNC('month', date_received) AS complaint_month,
        COUNT(*) AS complaint_count
    FROM complaints
    GROUP BY DATE_TRUNC('month', date_received)
),
comparison AS (
    SELECT
        complaint_month,
        complaint_count,
        LAG(complaint_count) OVER (
            ORDER BY complaint_month
        ) AS previous_month_complaints,
        LAG(complaint_count, 12) OVER (
            ORDER BY complaint_month
        ) AS previous_year_complaints
    FROM monthly_complaints
)
SELECT
    complaint_month,
    complaint_count,
    previous_month_complaints,
    ROUND(
        (complaint_count - previous_month_complaints) * 100.0 /
        NULLIF(previous_month_complaints, 0), 2
    ) AS month_growth_percentage,
    previous_year_complaints,
    ROUND(
        (complaint_count - previous_year_complaints) * 100.0 /
        NULLIF(previous_year_complaints, 0), 2
    ) AS year_growth_percentage
FROM comparison
ORDER BY complaint_month desc

-- 3. Which months or quarters experience the highest complaint volumes?
SELECT
    TO_CHAR(date_received, 'Month') AS complaint_month,
    EXTRACT(MONTH FROM date_received) AS month_number,
    COUNT(*) AS complaints_count
FROM complaints
GROUP BY
    TO_CHAR(date_received, 'Month'),
    EXTRACT(MONTH FROM date_received)
ORDER BY complaints_count DESC;

SELECT
    EXTRACT(YEAR FROM date_received) AS complaint_year,
    EXTRACT(QUARTER FROM date_received) AS complaint_quarter,
    COUNT(*) AS complaints_count
FROM complaints
GROUP BY
    complaint_year,
    complaint_quarter
ORDER BY complaints_count DESC;

-- 4. What percentage of total complaints receive a timely response?
SELECT ROUND(COUNT(*) * 100.00 /(SELECT COUNT(*) FROM complaints),2) AS timely_response_percent
FROM complaints c
JOIN responses r
ON c.id = r.complaint_id
WHERE r.timely_response = TRUE

-- 5. What percentage of complaints receive an untimely response?
SELECT ROUND(COUNT(*)*100.00/(SELECT COUNT(*) FROM complaints),2) as untimely_response_percent
FROM complaints c 
JOIN responses r
ON c.id=r.complaint_id
WHERE r.timely_response=FALSE

-- 6. What is the distribution of complaints across different response outcomes?
SELECT company_response_to_consumer, COUNT(*) as total_complaints,ROUND(COUNT(*)*100.00/(SELECT COUNT(*) FROM responses),2) as percentage
FROM responses
GROUP BY company_response_to_consumer
ORDER BY total_complaints DESC