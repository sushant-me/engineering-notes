# Splunk: stats versus tstats on indexed fields (2025-07-20)

| tstats summariesonly=t count from datamodel=Authentication.Authentication
    where Authentication.action=failure by Authentication.src span=5m
