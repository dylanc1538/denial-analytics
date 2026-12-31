# Denial Analytics

SQL analysis of orthopedic surgical claim denials (spine + sports medicine)
using DuckDB and Python.

Data is synthetic, modeled on real-world denial patterns.
No patient or client information is included.

## What I found 
- Aetna Generates the most denials- about 28 percent of the denials, with an average of $14,589 each. Cigna generates 16 of 90 at $24,563 each. Empire BCBS with 16 of 90 at $21,373 each. 
- 54 percent of denied dollars were potentially preventable before submission. I grouped no auth, timely filing, missing or invalid claim information, and wrong modifier as preventable. Together they make up 44 of 90 denials and $1,000,490 of $1,841,930 billed. These are process errors, not clinical disagreements.
- Recovery depends heavily on the denial reason, from 61.5% on missing information to 27.8% on bundling. Timely filing was worse still, but that's only 1 paid out of 8.
## What I'd do about it
Each month, show the client their denied dollars by root cause, starting with missing authorizations and claim information errors ($664,840, or 36% of billed dollars denied). Agree on one fix with a named owner, keep working the claims that can still be recovered, and check next quarter whether that share dropped.