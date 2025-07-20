**`tstats` reads only index files and accelerated data-model summaries, never raw events, so a field that exists only as a search-time extraction comes back empty there while `stats` counts it.**

```sql
| tstats count where index=main by host span=5m
| stats count by host span=5m
| stats count by action
| tstats count where index=main by action
```

Run each pair over the same time range. Confirmation: the `host` pair returns matching counts, because `host` is indexed metadata that both commands can read, while the `action` pair returns numbers under `stats` and empty cells under `tstats` unless `action` was indexed or added to an accelerated data model.

Failure looks like a panel in a dashboard that renders empty with no error, or a `tstats` search that fails with a field-not-found message for a field the `stats` search one line above it happily aggregates. A related trap is `summariesonly=t` on a data model that is not accelerated, which returns zero rows rather than an error.
