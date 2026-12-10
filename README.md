# S7NS for Venice AI

Start with [VENICE_START_HERE.txt](VENICE_START_HERE.txt). This repo contains S7NS story files and production references, organized for retrieving the relevant character, act, or historical passage.

| Looking for | Open |
| --- | --- |
| The latest pirate work | [Pirate saga reading order and source status](stories/pirate-saga/README.md) |
| Space Saga | [Acts 1–22](stories/space-saga/acts/README.md), [November work handoff](stories/space-saga/S7NS_SPACE_SAGA_WORK_HANDOFF_20261129/001.txt) |
| Tournament remaster | [Script collection and alternate production cut](stories/tournament-remaster/) |
| Characters | [Sins](characters/sins/README.md), [supporting cast](characters/supporting/README.md), [pirate and crossover cast](characters/pirate-and-crossover/README.md) |
| T.P.P., S7NS operations, BELLY, other factions | [Factions and systems](world/factions-and-systems/README.md) |
| Runeterra | [October character owners](archive/october-snapshot/character_sources/runeterra_extended/), [world reference](archive/october-snapshot/reference/runeterra/) |
| History and exact wording | [History index](history/README.md) |
| Source files and exact provenance | [Index guide](indexes/README.md), [original project bundles](archive/originals/) |

## Use in Venice

In Venice chat, attach `VENICE_START_HERE.txt`, the matching act or character file, and any relevant continuity checkpoint. If you're using a Venice-powered client with an authenticated checkout, point it to this README and let it read the linked files as needed. The repository is private, so a GitHub URL by itself will not give Venice's public web scraper access.

From a checkout, search the current-facing material first.

```bash
rg -in 'leatherwing|strongbox' stories/pirate-saga
rg -in 'bee moo|b[.] moo' characters world
rg -in 'black marrow' history archive/october-snapshot/character_sources
```
