from pydantic import BaseModel, Field
from datetime import date


class DateRangeQuery(BaseModel):
    start_date: date = Field(..., description="Start date for the period (YYYY-MM-DD)")
    end_date: date = Field(..., description="End date for the period (YYYY-MM-DD)")


class ThreatActorQuery(BaseModel):
    threatactor_id: int = Field(..., description="Threat Actor ID")


class ToolTypeQuery(BaseModel):
    tool_type: str = Field(..., description="Tool type to filter by")
