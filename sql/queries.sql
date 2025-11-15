-- Query 1: Date Operation
-- Find all Indicators of Compromise first seen within a specific date range
-- Parameters: start_date, end_date
SELECT 
    ioc_id,
    ioc_type,
    ioc_value,
    first_seen,
    last_seen,
    confidence_level,
    description
FROM IndicatorOfCompromise
WHERE first_seen BETWEEN ? AND ?
ORDER BY first_seen DESC;

-- Query 2: Multi-Join (≥3 tables)
-- For a given ThreatActor, list all TTPs, campaigns, and malware used
-- Parameters: threatactor_id
SELECT 
    ta.name AS threat_actor,
    c.name AS campaign_name,
    ap.name AS attack_pattern,
    ap.mitre_id,
    ap.tactic,
    m.name AS malware_name,
    m.malware_type
FROM ThreatActor ta
JOIN threatactor_launches_campaign tlc ON ta.threatactor_id = tlc.threatactor_id
JOIN Campaign c ON tlc.campaign_id = c.campaign_id
JOIN campaign_uses_attackpattern cua ON c.campaign_id = cua.campaign_id
JOIN AttackPattern ap ON cua.attackpattern_id = ap.attackpattern_id
JOIN campaign_deploys_malware cdm ON c.campaign_id = cdm.campaign_id
JOIN Malware m ON cdm.malware_id = m.malware_id
WHERE ta.threatactor_id = ?
ORDER BY c.start_date DESC, ap.name;

-- Query 3: Window Function
-- Rank victim organizations by criticality level within each sector
SELECT 
    s.name AS sector_name,
    v.organization_name,
    v.criticality_level,
    v.country,
    v.attack_date,
    RANK() OVER (PARTITION BY s.sector_id ORDER BY 
        CASE v.criticality_level
            WHEN 'Critical' THEN 1
            WHEN 'High' THEN 2
            WHEN 'Medium' THEN 3
            WHEN 'Low' THEN 4
        END) AS criticality_rank
FROM Victim v
JOIN Sector s ON v.sector_id = s.sector_id
ORDER BY s.name, criticality_rank;

-- Query 4: Set Division
-- Find ThreatActors who have used every Tool of a specific type
-- Parameters: tool_type
SELECT 
    ta.threatactor_id,
    ta.name AS threat_actor,
    ta.sophistication_level,
    COUNT(DISTINCT t.tool_id) AS tools_used
FROM ThreatActor ta
JOIN threatactor_uses_tool tut ON ta.threatactor_id = tut.threatactor_id
JOIN Tool t ON tut.tool_id = t.tool_id
WHERE t.tool_type = ?
GROUP BY ta.threatactor_id, ta.name, ta.sophistication_level
HAVING COUNT(DISTINCT t.tool_id) = (
    SELECT COUNT(*) 
    FROM Tool 
    WHERE tool_type = ?
);

-- Query 5: Conditional Aggregation with HAVING
-- List campaigns with more Initial Access TTPs than Defense Evasion TTPs and total TTP count > 3
SELECT 
    c.campaign_id,
    c.name AS campaign_name,
    c.start_date,
    c.objective,
    SUM(CASE WHEN ap.tactic = 'Initial Access' THEN 1 ELSE 0 END) AS initial_access_count,
    SUM(CASE WHEN ap.tactic = 'Defense Evasion' THEN 1 ELSE 0 END) AS defense_evasion_count,
    COUNT(ap.attackpattern_id) AS total_ttp_count
FROM Campaign c
JOIN campaign_uses_attackpattern cua ON c.campaign_id = cua.campaign_id
JOIN AttackPattern ap ON cua.attackpattern_id = ap.attackpattern_id
GROUP BY c.campaign_id, c.name, c.start_date, c.objective
HAVING SUM(CASE WHEN ap.tactic = 'Initial Access' THEN 1 ELSE 0 END) > 
       SUM(CASE WHEN ap.tactic = 'Defense Evasion' THEN 1 ELSE 0 END)
   AND COUNT(ap.attackpattern_id) > 3
ORDER BY total_ttp_count DESC;

-- Query 6: Outer Join with NULL Handling
-- List all vulnerabilities and campaigns that exploited them (show NULL if never exploited)
SELECT 
    v.vulnerability_id,
    v.cve_id,
    v.cvss_score,
    v.severity,
    v.description AS vulnerability_description,
    COALESCE(c.name, 'Never Exploited') AS campaign_name,
    COALESCE(c.start_date, NULL) AS exploitation_date,
    COALESCE(c.objective, 'N/A') AS campaign_objective
FROM Vulnerability v
LEFT JOIN campaign_exploits_vulnerability cev ON v.vulnerability_id = cev.vulnerability_id
LEFT JOIN Campaign c ON cev.campaign_id = c.campaign_id
ORDER BY v.cvss_score DESC, v.cve_id;
