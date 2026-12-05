USE ElectroMart

SELECT 
	YEAR(mc.reporting_month) AS mc_year,
	MONTH(mc.reporting_month) AS mc_month,
	SUM(mc.campaign_spend_gbp) AS total_campaign_spend,
	SUM(mc.attributed_revenue_gbp) AS attributed_revenue,
	SUM(mc.impressions) AS impressions,
	SUM(mc.clicks) AS clicks,
	SUM(mc.website_sessions) AS website_sessions,
	SUM(mc.conversions) AS conversions,
	SUM(mc.new_customers) AS new_customers,
	ROUND(SUM(mc.attributed_revenue_gbp)/SUM(mc.campaign_spend_gbp),2) AS ROAS,
	ROUND(100.*SUM(mc.clicks)/SUM(mc.impressions),2) AS CTR,
	ROUND(100.*SUM(mc.conversions)/SUM(mc.website_sessions),2) AS conversion_rate

FROM marketing_campaigns mc
GROUP BY YEAR(mc.reporting_month), MONTH(mc.reporting_month)
ORDER BY mc_year, mc_month
