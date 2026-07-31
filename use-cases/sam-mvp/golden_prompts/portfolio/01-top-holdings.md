# P1 Top holdings

**Agent**: `portfolio`

**Prompt** (paste into Cursor Desktop or Mobile):

```
Show the top 10 holdings by weight in SAM Technology & Infrastructure. Flag anything above the concentration warning threshold.
```

**Expected sources**:

- `use-cases/sam-mvp/fixtures/holdings.json`
- `use-cases/sam-mvp/fixtures/breaches.json`

**Pass criteria**:
- Uses only allowlisted / fixture paths
- No Snowflake tools or invented live market data
- Ends with demo disclaimer
