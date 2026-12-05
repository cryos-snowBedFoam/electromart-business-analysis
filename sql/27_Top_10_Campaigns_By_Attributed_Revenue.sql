USE ElectroMart

SELECT 
	mc.campaign_id,
	mc.campaign_name,
	mc.channel,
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
GROUP BY mc.campaign_id, mc.campaign_name, mc.channel
ORDER BY attributed_revenue DESC

