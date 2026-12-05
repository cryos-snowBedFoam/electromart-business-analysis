USE ElectroMart

SELECT 
	mc.campaign_id,
	mc.campaign_name,
	mc.channel,
	SUM(mc.campaign_spend_gbp) AS total_campaign_spend,
	SUM(mc.attributed_revenue_gbp) AS attributed_revenue,
	ROUND(SUM(mc.attributed_revenue_gbp)/SUM(mc.campaign_spend_gbp),2) AS ROAS

FROM marketing_campaigns mc
GROUP BY mc.campaign_id, mc.campaign_name, mc.channel
ORDER BY ROAS DESC

