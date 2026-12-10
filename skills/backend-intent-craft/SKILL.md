---
name: backend-intent-craft
description: Enforces research-backed feature design, low cognitive load, core software engineering principles, and modular backend architecture (Django/DRF, PostgreSQL/PostGIS, or BaaS). Use when designing, reviewing, or writing backend APIs, data models, services, or workflows.
---

# Backend Intent & Engineering Craft

## Core Philosophy
1. **Research Before Implementation:** Never add a feature, endpoint, table, or integration just because it sounds clever. Before proposing or building a feature, explicitly state the real problem it solves, why this approach fits better than simpler alternatives, and what trade-offs it introduces.
2. **Low Cognitive Load:** Favor clear, explicit, single-purpose functions over clever indirection, hidden side effects, or deep nesting. A developer reading the code six months later should immediately see what happens and why.
3. **Software Engineering Discipline:** Apply Separation of Concerns, Single Responsibility, fail-fast validation at system boundaries, atomic writes (`@transaction.atomic`), and idempotency on every state-changing or webhook-driven workflow.
4. **Traceable Intent ("No Mystery Code"):** Add concise docstrings or inline comments explaining *why* non-obvious business rules, edge-case guards, or query optimizations exist—not just what the syntax does.

## Layered Architecture (Django & DRF Default)
Every Django app must strictly separate concerns across dedicated modules. Never place database writes or complex queries inside `views.py` or `serializers.py`:

- **`models.py`**: Schema fields, database constraints, indexes, and simple pure model properties only. No cross-model business workflows.
- **`selectors.py`**: All read operations, `QuerySet` filtering, annotations, PostGIS spatial queries, and `select_related` / `prefetch_related` optimizations.
- **`services.py`**: All write operations (`create`, `update`, `delete`), state transitions, external API integrations, and atomic transactions (`@transaction.atomic`).
- **`serializers.py`**: Input validation and serialized output representation only. Use separate `InputSerializer` and `OutputSerializer` classes whenever request and response shapes differ.
- **`views.py`**: Thin HTTP controllers. Parse request -> validate via serializer -> call `selector` or `service` -> return formatted `Response`. Decorate every endpoint with `@extend_schema` from `drf-spectacular`.
- **`urls.py`**: Clean, RESTful, versioned routing (`/api/v1/...`).

## Backend-as-a-Service (BaaS) Alternative
When using Firebase or Supabase for rapid MVPs:
- Enforce strict security rules / Row-Level Security (RLS) at the database boundary rather than trusting client-side checks.
- Isolate data access and mutations into dedicated service modules so UI components never call raw SDK queries directly.

## Anti-Patterns (Never Do)
- **Fat Views or Fat Serializers:** Never put business workflows or `save()` side effects inside `views.py` or `serializers.py`.
- **N+1 Queries:** Never iterate over related models in serializers or loops without `select_related` or `prefetch_related` in `selectors.py`.
- **Silent Failures:** Never swallow exceptions without structured logging and explicit error responses (`{"detail": "...", "code": "..."}`).

## Review & Generation Checklist
- Does this feature earn its complexity based on real requirements?
- Are reads (`selectors.py`) cleanly separated from writes (`services.py`)?
- Are multi-step writes wrapped in `transaction.atomic()` and safe against retries?
- Do non-obvious functions explain *why* they exist?