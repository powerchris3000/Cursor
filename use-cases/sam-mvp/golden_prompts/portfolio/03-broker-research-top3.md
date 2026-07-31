# P3 Broker research on top 3

**Agent**: `portfolio`

**Prompt** (paste into Cursor Desktop or Mobile):

```
Based on the largest positions, what does the latest broker research in the MVP corpus say about the top three holdings?
```

**Expected sources**:

- `use-cases/sam-mvp/fixtures/holdings.json`
- `use-cases/SAM/content_library/security/broker_research/technology/`

**Pass criteria**:
- Uses only allowlisted / fixture paths
- No Snowflake tools or invented live market data
- Ends with demo disclaimer
