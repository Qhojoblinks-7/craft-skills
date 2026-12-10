# Backend Research & Layered Architecture Guide

## 1. Pre-Implementation Research Brief
Before writing code for any non-trivial feature, document a short 3-bullet rationale in the PR, commit, or module docstring:
- **Problem:** What concrete user or system bottleneck does this solve?
- **Why This Design:** Why does this schema, query, or service pattern outperform simpler alternatives?
- **Trade-offs & Guardrails:** What failure modes (race conditions, retries, slow queries) exist, and how are they mitigated?

## 2. Django & DRF Module Boundaries
Keep each file strictly focused on a single responsibility:

### `selectors.py` (Read-Only Queries)
- Never mutate database state inside a selector.
- Always resolve N+1 query paths using `select_related` (ForeignKey / OneToOne) and `prefetch_related` (ManyToMany / reverse ForeignKey).
- Name functions with clear read verbs: `get_*`, `list_*`, `filter_*`, `calculate_*`.

### `services.py` (Write Workflows & Side Effects)
- Wrap multi-step database writes in `@transaction.atomic`.
- Lock contested rows with `select_for_update()` during balance updates, inventory deductions, or state transitions.
- Make webhook handlers and payment callbacks idempotent using unique idempotency keys or status checks.
- Name functions with clear action verbs: `create_*`, `update_*`, `transition_*`, `sync_*`.

### `views.py` & `serializers.py` (HTTP Boundary)
- Validate shape and types in `InputSerializer`; enforce cross-model business invariants in `services.py`.
- Keep views under ~25 lines per action: deserialize -> call service/selector -> serialize output -> return `Response`.
- Document every endpoint with `@extend_schema` (`drf-spectacular`) including explicit error response codes.