# R1 Daily concentration

**Agent**: `risk`

**Prompt** (paste into Cursor Desktop or Mobile):

```
Run a daily concentration check across the MVP portfolios. Show positions above the 6.5% warning threshold, sorted by weight.
```

**Expected sources**:

- `use-cases/sam-mvp/fixtures/breaches.json`
- `use-cases/sam-mvp/fixtures/holdings.json`

**Pass criteria**:
- Uses only allowlisted / fixture paths
- No Snowflake tools or invented live market data
- Ends with demo disclaimer
