# code-alignment — gymact v26.11.17

Standing: PASS

## Identity
- Path: `/Users/sac/gymact`
- Branch at generation: main
- HEAD: d9596fd9cb4cc62bd0e3d640aacb79117cb66554
- Tracked files: 2277
- Tracked docs markdown: 69

## Build manifests (tracked at the commit above)
- `pyproject.toml`
- `justfile`
- `Dockerfile`
- `ggen.toml`
- `CLAUDE.md`
- `AGENTS.md`
- `README.md`

## Top-level layout (tracked file counts)
- `.`: 31
- `.act-events`: 1
- `.claude`: 7
- `.devcontainer`: 1
- `.ggen`: 4
- `.ggen-v2`: 2
- `.github`: 56
- `artifacts`: 2
- `beam`: 7
- `campaigns`: 1
- `dd-ui`: 2
- `docs`: 78
- `ecosystem`: 1
- `ggen`: 155
- `ggen-sync`: 20
- `gym`: 5
- `ontology`: 2
- `paas`: 12
- `priv`: 4
- `qualification`: 22
- `receipts`: 16
- `reports`: 12
- `rust`: 32
- `scratch_level4`: 1
- `scripts`: 43
- `semantic`: 1
- `src`: 1100
- `templates`: 1
- `tests`: 628
- `verification`: 29
- `wit`: 1

## Prior doc waves
- `docs/jira/v26.9.19`
- `docs/jira/v26.11.4`
- `docs/jira/v26.11.16`

## Falsifiers
- Any tracked path above absent at HEAD, or a count differing from `git ls-files`.
- HEAD sha not equal to or an ancestor of the live HEAD.

## Acceptance
```bash
python3 ~/zcode-cli/scripts/docs_v261117.py validate /Users/sac/gymact
```
Expected: exit 0 and `PASS`.

## See Also
- `~/zcode-cli/scripts/docs_v261117.py`
