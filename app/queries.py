from app.db import get_connection
from datetime import date


def get_iocs_by_date_range(start_date: date, end_date: date):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
            SELECT 
                ioc_id,
                ioc_type,
                ioc_value,
                first_seen,
                last_seen,
                confidence_level,
                description
            FROM IndicatorOfCompromise
            WHERE first_seen BETWEEN %s AND %s
            ORDER BY first_seen DESC
            """,
            (start_date, end_date),
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()


def get_actor_ttps_campaigns_malware(threatactor_id: int):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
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
            WHERE ta.threatactor_id = %s
            ORDER BY c.start_date DESC, ap.name
            """,
            (threatactor_id,),
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()


def get_victim_criticality_ranking():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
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
            ORDER BY s.name, criticality_rank
            """
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()


def get_actors_using_all_tools_of_type(tool_type: str):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
            SELECT 
                ta.threatactor_id,
                ta.name AS threat_actor,
                ta.sophistication_level,
                COUNT(DISTINCT t.tool_id) AS tools_used
            FROM ThreatActor ta
            JOIN threatactor_uses_tool tut ON ta.threatactor_id = tut.threatactor_id
            JOIN Tool t ON tut.tool_id = t.tool_id
            WHERE t.tool_type = %s
            GROUP BY ta.threatactor_id, ta.name, ta.sophistication_level
            HAVING COUNT(DISTINCT t.tool_id) = (
                SELECT COUNT(*) 
                FROM Tool 
                WHERE tool_type = %s
            )
            """,
            (tool_type, tool_type),
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()


def get_campaigns_by_ttp_aggregation():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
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
            ORDER BY total_ttp_count DESC
            """
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()


def get_vulnerabilities_with_campaigns():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            """
            SELECT 
                v.vulnerability_id,
                v.cve_id,
                v.cvss_score,
                v.severity,
                v.description AS vulnerability_description,
                COALESCE(c.name, 'Never Exploited') AS campaign_name,
                c.start_date AS exploitation_date,
                COALESCE(c.objective, 'N/A') AS campaign_objective
            FROM Vulnerability v
            LEFT JOIN campaign_exploits_vulnerability cev ON v.vulnerability_id = cev.vulnerability_id
            LEFT JOIN Campaign c ON cev.campaign_id = c.campaign_id
            ORDER BY v.cvss_score DESC, v.cve_id
            """
        )
        results = cursor.fetchall()
        return results
    finally:
        cursor.close()
        conn.close()
