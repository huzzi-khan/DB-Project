from fastapi import APIRouter, HTTPException
from app import queries
from app import models

router = APIRouter()


@router.post("/query/1/iocs-by-date", tags=["Complex Queries"])
def run_q1_iocs_by_date(params: models.DateRangeQuery):
    try:
        results = queries.get_iocs_by_date_range(params.start_date, params.end_date)
        if not results:
            raise HTTPException(
                status_code=404, detail="No IoCs found for the given date range"
            )
        return {"query_description": "IoCs by Date Range", "data": results}
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/query/2/actor-ttps-campaigns-malware", tags=["Complex Queries"])
def run_q2_actor_ttps_campaigns_malware(params: models.ThreatActorQuery):
    try:
        results = queries.get_actor_ttps_campaigns_malware(params.threatactor_id)
        if not results:
            raise HTTPException(
                status_code=404,
                detail=f"No data found for ThreatActor ID: {params.threatactor_id}",
            )
        return {
            "query_description": "TTPs, Campaigns, and Malware for Threat Actor",
            "data": results,
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/query/3/victim-criticality-ranking", tags=["Complex Queries"])
def run_q3_victim_criticality_ranking():
    try:
        results = queries.get_victim_criticality_ranking()
        if not results:
            raise HTTPException(status_code=404, detail="No victim data found")
        return {
            "query_description": "Victim Organizations Ranked by Criticality per Sector",
            "data": results,
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.post("/query/4/actors-using-all-tools", tags=["Complex Queries"])
def run_q4_actors_using_all_tools(params: models.ToolTypeQuery):
    try:
        results = queries.get_actors_using_all_tools_of_type(params.tool_type)
        if not results:
            raise HTTPException(
                status_code=404,
                detail=f"No actors found using all tools of type: {params.tool_type}",
            )
        return {
            "query_description": "Threat Actors Using All Tools of Specified Type",
            "data": results,
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/query/5/campaigns-ttp-aggregation", tags=["Complex Queries"])
def run_q5_campaigns_ttp_aggregation():
    try:
        results = queries.get_campaigns_by_ttp_aggregation()
        if not results:
            raise HTTPException(
                status_code=404, detail="No campaigns matching criteria"
            )
        return {
            "query_description": "Campaigns with More Initial Access TTPs than Defense Evasion TTPs",
            "data": results,
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))


@router.get("/query/6/vulnerabilities-with-campaigns", tags=["Complex Queries"])
def run_q6_vulnerabilities_with_campaigns():
    try:
        results = queries.get_vulnerabilities_with_campaigns()
        if not results:
            raise HTTPException(status_code=404, detail="No vulnerability data found")
        return {
            "query_description": "All Vulnerabilities with Exploiting Campaigns",
            "data": results,
        }
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
