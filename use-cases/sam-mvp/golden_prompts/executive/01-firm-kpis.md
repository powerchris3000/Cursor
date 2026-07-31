# E1 Firm KPIs

**Agent**: `executive`

**Prompt** (paste into Cursor Desktop or Mobile):

```
Give me the key performance highlights for the firm as of the latest MVP data. Include AUM, net flows, and top/bottom strategies.
```

**Expected sources**:

- `use-cases/sam-mvp/fixtures/firm_kpis.json`

**Pass criteria**:
- Uses only allowlisted / fixture paths
- No Snowflake tools or invented live market data
- Ends with demo disclaimer
