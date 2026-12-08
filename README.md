# GymAct

GymAct (`pyproject.toml` [project] name `gymact`, version `26.11.17`, MIT, Sean Chatman) is a
"Public-semantic execution profile for bounded benchmark and gym worlds" (pyproject description):
a Python library and CLI for turning admitted computational intent into independently verified
consequence. `src/gymact/dcm.py` is the canonical public API facade ("Canonical Design for
Combinatorial Maximum public API"), and `src/gymact/runtime.py` ships the `GymAct` reference
kernel plus `ProductionGymAct`, whose consequential `act` port is BRCE-exclusive. The package
depends on Pydantic, RDFlib/pySHACL, FastAPI, FastMCP, FastStream, Typer, BLAKE3 and RFC8785
(pyproject `[project] dependencies`).

GymAct is the lawful executable-world layer for AutoFDE. Its production architecture is
**Design for Combinatorial Maximum (DCM)**. GymAct does not choose a planner/provider/tool first
and then guard that choice. It preserves the maximum bounded set of lawful reversible
possibilities before any irreversible selection:

```text
public RDF possibility graph
  -> SHACL admission
  -> lossless runtime projection
  -> structural scan
  -> complete maximal proven-reversible closure
  -> applicability filter
  -> empirical/Pareto retrieval when useful
  -> explicit semantic irreversible cut
  -> fresh authority admission
  -> BRCE
  -> consequence
  -> independent observation
  -> verification
  -> closure-bound receipt
  -> replay
```

The design invariant is **zero unreceipted actuation**. Planner output, model output, graph
queries, caches, compiled routes, MCP calls and transport payloads are powerless candidates.
Consequential DO is a separately admitted transition.

## Design for Combinatorial Maximum

The canonical public API is `gymact.dcm`. The possibility graph is the decision authority; Python
objects are runtime projections of public RDF semantics. The autonomous execution-loop surface
lives in `gymact.execution_loop` (ExecutionRequest -> ExecutionProvider -> ExecutionReceipt); it is
simulated in-process and nothing there actuates production.

DCM preserves alternatives across planners, providers, parameterizations, effectors, verifiers,
policies and controllers. A failed edge is recorded as topology and does not invalidate siblings.
Only edges mechanically proven `REVERSIBLE` enter reversible closure:

```text
COMPENSATABLE != REVERSIBLE
UNKNOWN != REVERSIBLE
IRREVERSIBLE != REVERSIBLE
```

Resource bounds are explicit. If closure is truncated, truncation is evidence and an irreversible
cut is refused.

Every DO edge must carry powerless identity for the exact action, subject, capability, verifier
and expected effect. Exploration never traverses DO. An explicit cut then binds the exact graph,
complete closure, path, DO morphism, semantic consequence, prepared intent, grant, selector and
selection evidence before BRCE can execute.

Consequential receipts preserve the same decision identity, so replay can detect changed graph
topology, changed closure computation or a changed irreversible choice even if the final external
API call looks identical.

See [`docs/explanation/combinatorial-maximum.md`](docs/explanation/combinatorial-maximum.md) and
the machine law inventory at `src/gymact/schemas/dcm-v26.8.7.json`.

## Public semantic authority

GymAct prefers public vocabularies rather than a proprietary ontology runtime. The semantic
profile (`src/gymact/ontology/profile.ttl`, constraints in `profile.shacl.ttl`) binds public
vocabularies through its `@prefix` lines: PROV-O (`prov:`), P-PLAN (`pplan:`), SOSA (`sosa:`),
ODRL (`odrl:`), SHACL (`sh:`), SKOS (`skos:`), DCTERMS (`dct:`), EARL (`earl:`), DQV (`dqv:`),
QUDT (`qudt:`), DCAT (`dcat:`) and OWL-Time (`time:`), tied together by the W3C Profile
vocabulary (`prof:isProfileOf`) alongside the WoT Thing Description prefix (`td:`).

`urn:gymact:*` resources are reserved for profile resources, ABox identities, SKOS concepts and
SHACL shapes. The DCM RDF projection uses public predicates/classes; GymAct does not need a
proprietary RDF/OWL TBox to represent the possibility graph.

## Authority and consequence

Production surfaces instantiate `ProductionGymAct`. Direct raw `act()` is a typed receipted
refusal. The canonical production path is a DCM-selected, cut-bound request into BRCE.

These are deliberately different claims:

```text
command accepted
!= action performed
!= world changed
!= desired postcondition
!= independently verified objective
```

A request naming an authority reference does not grant that authority. CLI authority is supplied
through a separate operator-controlled source; REST/MCP/event transports cannot install or widen
the runtime authority resolver.

## Cognition compilation

Repeated successful cognition is compiled into a **graph route**, not cached execution authority:

```text
cold reasoning
  -> admitted possibility graph
  -> reversible path + DO frontier
  -> witnessed receipts
  -> compiled graph route
  -> re-admission against current graph
  -> fresh irreversible cut + authority
```

This is the route from cold -> warm -> hot operation while preserving identical or stronger
consequence law.

## Empirical selection

Historical performance cannot create applicability. The canonical empirical possibility index
requires:

1. the current set of lawfully eligible combination identities;
2. a valid receipt ledger;
3. witnessed standing for each empirical record;
4. verified consequence before an `ALIVE` record may enter ranking.

Only then is a Pareto frontier computed over cost, wall time, compute, human intervention, risk,
verification confidence and value.

## Providers and interfaces

GymAct supports a generic provider SPI (`src/gymact/provider_spi.py`) and real provider families
for bounded local and network worlds, with browser/cloud/Kubernetes/IaC/SaaS/robotics/OT classes
represented through provider/profile extension rather than by flattening their physics.

Public surfaces include Python/Pydantic, CLI/Typer, REST/OpenAPI/FastAPI, MCP/FastMCP,
FastStream/A2A-style event transport, RDF/JSON-LD, OCEL and planner/process projections.

Compatibility surfaces from the pre-DCM runtime remain where needed for migration, but they are not
canonical production decision authority.

## Evidence standing

GymAct distinguishes implementation from witnessed execution. DCM source implementation is
`STRUCTURAL` until the full exact-subject chain executes:

```text
RDF admission
-> complete maximal closure
-> semantic frontier
-> explicit cut
-> real consequence
-> independent verification
-> closure-bound receipt
-> exact replay
```

Source publication, importability, mocks, or earlier provider executions do not establish DCM
`ALIVE`. The machine execution overlay is `src/gymact/schemas/dcm-evidence-v26.8.7.json`.

## Development

The repository uses Python 3.11-3.13 (`requires-python = ">=3.11,<4.0"` in pyproject.toml),
Pydantic, RDFLib/pySHACL, FastAPI, FastMCP, FastStream, Typer, BLAKE3/RFC8785 evidence and strict
tests. The release contract also checks packaging, documentation, lock resolution and the
production container.

`justfile` describes itself as the "local mirror of .github/workflows/ci.yml (release
verification contract)". Among its 36 recipes (`git show HEAD:justfile | rg -c
'^[a-z][a-z0-9_-]*( [a-z]+="")?:'` -> 36) are `default`/`all` (= `lock test package docs`),
`lock`, `test` (optional `version=` argument, e.g. `just test 3.12`), `test-matrix` (3.11, 3.12,
3.13), `package`, `docs` (`uv run zensical build --clean`), `composition-court`,
`ggen-bridge-check` (needs a real `ggen` binary on PATH), `ggen-gates-check` (runs
`scripts/run_sparql_gates.py`, no `ggen` binary needed), `ocel-standing`, `capability-manifest`,
`observe-independence-check`, `container` (builds the production image and probes it with Docker),
and the `act-*` recipes ("local GitHub Actions parity": the real workflows run locally via `act`
instead of on GitHub-hosted runners). Everything except `lock`, `test`, `package` and `docs` is
outside `all`. The `test` recipe runs `uv sync --all-extras --group dev`,
`uv run coverage run -m pytest -v`, `uv run coverage report` (pyproject `fail_under = 85`),
`ruff check` and `ruff format --check` on `src tests`, and greps `tests` for
`unittest.mock`/`Mock`/`patch`/`monkeypatch.setattr`-style seams, failing on any hit.

`CONTRIBUTING.md` requires every gym under `src/gymact/gyms/<name>.py` to ship both a real
unit test and a real episode script (`scripts/run_<name>_episode.py`) that commits an OCEL 2.0 log
under `reports/ocel/<name>/`.

Install from a checkout with `uv sync --all-extras --group dev` (what `just test` runs). Optional
extras declared in pyproject.toml: `gyms`, `cube`, `dspy`, `bpmn`, `tau2-bench`.

CLI entry points (`[project.scripts]`): `gymact` (`gymact.cli:app`), `gymact-survival`
(`gymact.survival_cli:main`) and `gymact-commerce-dfcm` (`gymact.commerce_dfcm_cli:main`).

Use:

```bash
gymact dcm-status
gymact dcm-requirements
gymact explore <court-request.json>
gymact execute <request.json> --authority-file <operator-authority.json>
gymact-survival --subject <subject> --workload-id <workload-id> --output-dir <dir>
```

`gymact execute` is DCM-first. The hidden `execute-admitted` command is compatibility only.
Other `gymact` commands defined in `src/gymact/cli.py` include `version`, `contract`, `serve`,
`observe`, `verify`, `reconcile`, `replay`, `benchmark`, `doctor`, `validate-profile`,
`export-profile`, `export-bundle`, `providers`, `capabilities`, `inspect`, `prepare`,
`requirements`, `crown-status` and `errc-status`.

`gymact-survival` manufactures canonical survival qualification artifacts -- `--subject`,
`--workload-id`, and `--output-dir` are required (other flags default: `--scenario-id canonical`,
`--horizon 10`, `--repetitions 1`) -- writing `manifest.json`, `campaign.jsonl`, and `receipts.json`
into the output directory; `--force` replaces existing artifacts, and a refusal (existing output
without `--force`) prints `survival-campaign-refused:` to stderr and exits 2
(`src/gymact/survival_cli.py`).

Because `execute` always materializes a fresh environment inside the same invocation, its
environment id (a random `uuid4()`) cannot be known when the request file is written. The request
sentinel `subject.provider_ref` (and `grant.subject.provider_ref`) may therefore be the literal
`$SELF_MATERIALIZED_ENVIRONMENT_ID` (`SELF_MATERIALIZED_SUBJECT` in `src/gymact/cli.py`): it is
substituted with the environment id this invocation just materialized, before the identity check.
A request naming any real, pre-known `provider_ref` is unaffected -- it is still identity-checked
and still refused with `SUBJECT_PROVIDER_IDENTITY_MISMATCH` on a genuine mismatch.

Run the HTTP surface:

```bash
gymact serve --host 127.0.0.1 --port 8000
```

Python:

```python
from gymact import (
    ActuationIntent,
    AllowListAuthorityResolver,
    GymAct,
    MaterializationIntent,
    MemoryProvider,
)

AUTHORITY = "urn:example:authority"
SET = "urn:gymact:memory:capability:set"

runtime = GymAct(authority_resolver=AllowListAuthorityResolver({AUTHORITY}))
runtime.register_provider(MemoryProvider())

materialized = await runtime.materialize(
    MaterializationIntent(
        provider="memory",
        config={"initial": {"healthy": False}, "requires_authority": True},
    )
)
assert materialized.episode is not None

episode = materialized.episode
result = await runtime.act(
    ActuationIntent(
        episode_id=episode.episode_id,
        capability=SET,
        payload={"key": "healthy", "value": True},
        authority_ref=AUTHORITY,
    )
)
verification = await runtime.verify(episode.episode_id, {"healthy": True})
assert result.accepted
assert verification.passed
assert runtime.verify_evidence_chain()
```

`AllowListAuthorityResolver` is a deterministic reference implementation for tests and isolated
local gyms. It is not a substitute for BRCE or another production policy decision point.

## Native surfaces

All surfaces call the same runtime and Pydantic intents/results; they do not reimplement GymAct
semantics.

```python
from gymact.surfaces.fastapi import create_app
from gymact.surfaces.fastmcp import create_mcp
from gymact.surfaces.faststream import create_stream_app

api = create_app(runtime)
mcp = create_mcp(runtime)
stream = create_stream_app(broker, runtime)
```

The FastMCP surface also exposes `probe_repo`, a read-only repository prober (README/
pyproject/setup.py plus a truncated top-level listing). It has no shell/exec access -- actual
command execution stays behind `actuate()`/authority, unaffected by this tool's presence.

FastStream accepts the caller's broker so GymAct does not choose Kafka, NATS, RabbitMQ, Redis, or
MQTT on the caller's behalf. Transport authentication remains a transport concern; it does not
grant world-transition authority.

A BEAM client projection lives under `beam/gymact_ex/` (`mix.exs` app `:gymact_ex`).

## Provider plugins

Provider plugin discovery uses the `gymact.providers` entry-point group
(`PROVIDER_ENTRYPOINT_GROUP` in `src/gymact/plugins.py`) and is metadata-only. Plugin modules are
imported only after an explicit named load request.

```python
from gymact import discover_provider_plugins, load_provider_plugin

available = discover_provider_plugins()
loaded = load_provider_plugin("my-provider")
```

Missing plugins are `UNSUPPORTED`; duplicate identities are `REFUSED`; import or contract failures
are `BLOCKED` with hashed error evidence.

## Semantic authority and manufacture

A capability is represented publicly as `sosa:Procedure`. The provider-private binding does not
define its meaning. `ProfileAuthority.validate_capabilities()` projects canonical Pydantic
capabilities to RDF and admits them through real SHACL.

`build_contract()` publishes the exact operation vocabulary, public semantic dependencies,
canonicalization/digest algorithms, and JSON Schemas. The contract is self-digested and
independently verifiable.

`export_manufacturing_bundle()` / `gymact export-bundle` emits:

```text
profile.ttl
profile.shacl.ttl
runtime-contract.jcs.json
```

This is the dependency-neutral handoff to ggen/Rust/WIT/WASM.

## Real gym providers

Beyond `MemoryProvider`, `gymact.gyms` has several providers that each drive a genuinely real
external collaborator. The `justfile` `test` recipe greps `tests` for mock seams and fails on a
hit (`mock-grep: forbidden test seam found`).

- `cube_counter.CubeCounterProvider` -- an in-process CUBE reference task (`counter_cube`).
- `cube_container_counter.CubeContainerCounterProvider` -- a real Docker container running
  CUBE's `toy_benchmark` example.
- `ggen_legacy.GgenLegacyVerifierProvider` -- a real subprocess of the compiled
  `ggen-v26-8-1-verifier` binary against a real `~/ggen-legacy` checkout.
- `gymnasium_env.GymnasiumProvider` -- a real, already-installed `gymnasium` package's `Env`
  (default `CartPole-v1`).
- `mcp_client_session.McpClientSessionProvider` -- a real `fastmcp.Client` session against
  a real subject `FastMCP` server (defaults to `gymact.surfaces.fastmcp.create_mcp()`),
  driven only through `list_tools()`/`call_tool()`.
- `kubernetes_reconciliation.KubernetesReconciliationProvider` -- a real local Kubernetes
  cluster (`kind`/`k3d`/colima `--kubernetes`) via real `kubectl` subprocess calls; `verify()`
  polls real cluster-observed pod phase rather than trusting `kubectl apply`'s exit code.
- `kubernetes_goat.KubernetesGoatProvider` -- a real local Kubernetes cluster plus the real,
  vendored [kubernetes-goat](https://github.com/madhuakula/kubernetes-goat) checkout pinned in
  `~/autofde-lab/docs/papers/gym-lock.ttl` (`vendor-kubernetes-goat`); applies kubernetes-goat's
  own real `scenarios/<name>/*.yaml` Job manifests via `kubectl apply -f <real path>`, gated
  `DO`/authority-required throughout since it deploys real, deliberately-vulnerable workloads;
  `verify()` polls the real Job's `status.succeeded`.
- `terraform_plan.TerraformPlanProvider` -- a real `terraform`/`tofu` subprocess running
  `init -backend=false` and `plan` (never `apply`/`destroy`) against a real checked-out
  Terraform configuration directory.
- `terraform_docker_apply.TerraformDockerApplyProvider` -- a real `terraform`/`tofu` binary
  running `apply`/`destroy` against a hand-authored, checked-in local-only Docker config
  (`src/gymact/gyms/fixtures/terraform_docker`), against colima's real local Docker daemon.
- `tau2_bench.Tau2BenchProvider` -- the real `tau2` package (Sierra's tau2-bench / tau^3-bench),
  installed from the pinned sierra-research/tau2-bench git source named in pyproject's
  `tau2-bench` extra (`tau2 @ git+https://github.com/sierra-research/tau2-bench.git@668d3bc...`,
  Python 3.12-3.13 only; `vendor-tau2-bench` pin in autofde-lab's `docs/papers/gym-lock.ttl`): a
  simulated customer-service agent operating real domain tools (retail, airline) against tau2's
  own deterministic in-process domain database, driven through `tau2.registry`'s real
  `get_environment`/`get_tasks` factories -- never a re-derived shadow. Optional extra:
  `pip install gymact[tau2-bench]`.
- `terminal_bench.TerminalBenchProvider` -- the real PyPI `terminal-bench==0.2.18` package
  driving a real Docker container (the lab's vendored submodule pin is an uninitialized
  directory, so the documented fallback to the PyPI package is used). Optional extra:
  `pip install gymact[gyms]`.
- `vendor_benchmarks.VendorBenchmarkProvider` -- one exact-pinned provider per vendor
  benchmark in AutoFDE Lab's `docs/papers/gym-lock.ttl`; each provider only materializes after
  the real vendor checkout's Git HEAD equals its pinned revision, re-checks the pin before and
  after running a real cwd-bound, no-shell subprocess.

Standing is gated from the gyms' episode scripts and tests, not from the provider modules, through
`src/gymact/standing.py`: `require_standing` is the fail-loud consent contract and
`named_standing_skip` its named, visible collection-skip variant. For example
`"LOCAL_GYM:terraform-plan"` is claimed in `scripts/run_terraform_plan_episode.py` and
`tests/terraform_plan_support.py`, `"LOCAL_GYM:kubernetes-reconciliation"` in
`scripts/run_kubernetes_reconciliation_episode.py` and `tests/test_kubernetes_reconciliation.py`,
`"LOCAL_GYM:mcp-client-session"` in `scripts/run_mcp_client_session_episode.py`,
`"LOCAL_GYM:cube-counter"` in `tests/test_cube_counter.py` and `"LOCAL_GYM:ggen"` in
`tests/test_ggen_gym_contract.py`; `tests/test_gymnasium_env.py` gates instead on
`"LOCAL_EXTRA:gyms"`. Under `require_standing`, an unavailable collaborator fails loudly unless
`GYMACT_ALLOW_DEGRADED_STANDINGS` lists that exact standing (or `"*"`) -- a skip must be opted
into, never a silent default; under `named_standing_skip` the module (or single test) is skipped
with the standing string and the real reason in the message, and outside pytest it raises
`RuntimeError`.

`gymact.gyms.discovered.GenericDiscoveredProvider` generalizes this further: one provider
that runs an LLM-proposed, bounded subprocess recipe against an arbitrary checked-out repo,
rather than a hand-written adapter per benchmark subject. `scripts/discover_and_actuate.py`
is the end-to-end probe -> propose -> actuate -> OCEL driver; `scripts/ocel_standing.py`
derives actuation standing purely from the resulting on-disk OCEL log (schema validation +
`ConformanceChecker` replay + explicit ALIVE/solved check), never from script narration.

## Release admission

A GymAct artifact has release standing only when exact-head validation proves:

- public profile and extension ABoxes parse and SHACL-conform;
- zero custom GymAct TBox terms;
- capabilities admit as public `sosa:Procedure` resources;
- materialization and actuation authority fail closed;
- authority requirements cannot be lowered by reference scenario config;
- RFC8785 input admission and BLAKE3 known vectors pass;
- input/state/checkpoint and wall-clock bounds fail safely;
- idempotency/concurrent replay cannot duplicate consequences;
- in-memory and SQLite evidence chains verify, including SQLite restart replay;
- PROV/EARL evidence projection remains distinct from benchmark scoring;
- FastAPI, FastMCP, FastStream, and Typer execute their real contracts;
- Python 3.11/3.12/3.13 pass tests, coverage, lint, and format gates;
- wheel/sdist metadata passes and a clean wheel can validate/export its semantic and
  manufacturing bundles;
- strict docs and the production container build and probe successfully;
- CI captures the tested dependency resolution as an artifact.

The repository is a reusable library, so dependency ranges remain package metadata and
downstream applications own their deployment lock. CI's resolved lock is test evidence rather
than a lock imposed on downstream consumers.

External benchmark integrations retain their own execution standing. Importability is never
promoted into scenario-execution standing.

## Documentation

`docs/index.md` is the Diataxis-style documentation hub (built with zensical, `zensical.toml`).
Starting points: `docs/explanation/architecture.md`, `docs/explanation/assurance.md`,
`docs/explanation/combinatorial-maximum.md`, `docs/reference/reference.md`. Operational and
contribution rules are in `CONTRIBUTING.md`, `SECURITY.md`, `AGENTS.md` and `CLAUDE.md`;
`CHANGELOG.md` is maintained by commitizen (`[tool.commitizen]` in pyproject.toml).

## Repository status

| Item | Value | How it was derived |
| --- | --- | --- |
| As-of commit | `c1263423ef` | `git -C /Users/sac/gymact rev-parse HEAD` -> `c1263423efa82d4adb1e5aa7ee7a7da4405743cf` |
| Branch | `main` | branch name given by the sweep brief; HEAD commit `c1263423` |
| Primary language | Python (`.py`) | per-extension `git ls-files "*.<ext>" \| xargs wc -l`: `.py` 148412, `.ttl` 7458, `.yml` 4004, `.toml` 835, `.rs` 790, `.ex` 557, `.yaml` 378, `.sh` 346, `.exs` 235, `.tf` 52, `.wit` 38, `.hcl` 23 |
| Active source lines | 163128 | sum of the twelve `.py/.ttl/.yml/.toml/.rs/.ex/.yaml/.sh/.exs/.tf/.wit/.hcl` counts above (`.py` alone: `git ls-files "*.py" \| xargs wc -l \| tail -1` -> 148412 over 1737 files) |
| Last commit date | 2026-12-05T22:20:17-08:00 | `git -C /Users/sac/gymact log -1 --format=%cI` |
| README last changed | 2026-10-08T10:36:54-07:00 | `git -C /Users/sac/gymact log -1 --format=%cI -- README.md` |
| Status | active | HEAD commit 2026-12-05 is three days before the sweep date 2026-12-08; `git log --format=%cI --since='30 days ago' \| wc -l` -> 3 |

Package version note: pyproject.toml declares `26.11.17` while `src/gymact/__init__.py` sets
`__version__ = "26.10.8"` and the top CHANGELOG.md entry is `26.10.8 - 2026-10-08`.
