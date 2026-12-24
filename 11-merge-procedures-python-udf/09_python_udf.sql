CREATE OR REPLACE FUNCTION cafe_elt.normalize_order_tag(order_id STRING, amount FLOAT64)
RETURNS STRING LANGUAGE python
OPTIONS (
  runtime_version = 'python-3.11', entry_point = 'tag_batch',
  packages = ['pydantic==2.9.2'], container_cpu = 1, container_memory = '1Gi'
) AS r'''
import pandas as pd
from pydantic import BaseModel, Field
class OrderCheck(BaseModel):
    order_id: str = Field(min_length=4)
    amount: float = Field(ge=0)
def tag_batch(df: pd.DataFrame) -> pd.Series:
    out = []
    for oid, amt in zip(df['order_id'], df['amount']):
        v = OrderCheck(order_id=str(oid), amount=float(amt))
        out.append(f"{v.order_id.upper()}:{'HIGH_VALUE' if v.amount >= 500 else 'STANDARD'}")
    return pd.Series(out)
'''
