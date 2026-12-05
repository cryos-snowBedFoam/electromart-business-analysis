USE ElectroMart

SELECT 
	YEAR(cs.enquiry_created_at) AS enquiry_year,
	COUNT(cs.enquiry_type) AS total_enquiries,
	100.*SUM(
	CASE
		WHEN cs.enquiry_type ='Delivery' THEN 1. 
		ELSE 0.0
	END
	)/COUNT(cs.enquiry_type) AS delivery_enquiry_rate
FROM customer_support cs
WHERE YEAR(cs.enquiry_created_at) != 2026
GROUP BY YEAR(cs.enquiry_created_at)