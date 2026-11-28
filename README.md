# win-loss-reason-report

Ruby command line tool and library. Give it a CSV of closed deals with an outcome, a reason and an amount and it prints the win rate, then the lost reasons and won reasons ranked by count, share and money.

Part of the [OneGTMLab](https://www.onegtmlab.dev) free GTM tools. Background on the idea: [sales playbook](https://www.onegtmlab.dev/glossary/sales-playbook).

## Install

```
gem install win-loss-reason-report
```

## Use

CSV columns: outcome (won or lost), reason, amount. A blank reason is counted as (no reason logged).

```
$ ruby bin/win-loss-reason-report sample.csv
closed deals: 3 won, 5 lost, win rate 37.5%

why we lost
  price                        2   40.0%       27000
  (no reason logged)           1   20.0%        5000
  no decision                  1   20.0%        8000
  went with competitor         1   20.0%       22000

why we won
  integration fit              2   66.7%       48000
  speed to value               1   33.3%        9000
```

## Test

```
ruby test/run.rb
```

Offline, no network calls, no dependencies beyond the language runtime. MIT licensed.
