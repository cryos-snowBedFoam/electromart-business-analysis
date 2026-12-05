USE ElectroMart

SELECT 
	YEAR(cs.enquiry_created_at) AS enquiry_year,
	cs.resolution_status,
	COUNT(*) AS total_enquiries,
	ROUND(100.*COUNT(*)/(1.0*SUM(COUNT(*)) OVER (PARTITION BY YEAR(cs.enquiry_created_at))),2) AS status_rate
FROM customer_support cs
WHERE
	cs.enquiry_created_at >= '2024-01-01' AND cs.enquiry_created_at < '2026-01-01'
	AND cs.enquiry_type ='Delivery'
GROUP BY YEAR(cs.enquiry_created_at), cs.resolution_status
ORDER BY enquiry_year, cs.resolution_status