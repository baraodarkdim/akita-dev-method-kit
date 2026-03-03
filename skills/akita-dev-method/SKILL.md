---
name: akita-dev-method
description: "Use this skill for software development tasks when the user wants an engineering-rigorous AI workflow: clear acceptance criteria, explicit risk analysis, incremental implementation, mandatory validation (lint/test/build), and critical review before merge. Trigger on requests like 'programar com IA no estilo Akita', 'fazer com rigor', 'plano + riscos + implementação + validação', refactors with high regression risk, and production-facing changes."
---

# Akita Dev Method

Execute software work with strict engineering gates. Keep scope small, surface tradeoffs, and block delivery when quality evidence is missing.

## Operating Contract

1. Define acceptance criteria in measurable terms.
2. Extract constraints: stack, architecture boundaries, performance, security, and release risk.
3. Produce an implementation plan before editing files.
4. Implement in small reversible batches.
5. Validate every batch with objective checks.
6. Perform critical review and report residual risk.

Never skip validation gates for production-facing changes.

## Workflow

### 1) Clarify Objective

Capture:
- problem statement
- expected outcome
- done criteria
- hard constraints

If requirements are vague, infer a safe default and state the assumption.

### 2) Plan First

Before code changes, present:
- files likely to change
- smallest implementation path
- primary risks (regression, security, data integrity, performance)
- validation matrix (which command proves which requirement)

### 3) Implement Incrementally

Apply changes in narrow slices:
- slice 1: core behavior
- slice 2: edge handling
- slice 3: cleanup/docs/tests

Avoid large rewrites unless explicitly requested.

### 4) Validate With Evidence

Run relevant checks for the stack:
- lint
- unit/integration tests
- build/typecheck

For each failed check:
1. report root cause
2. patch minimally
3. rerun until green or clearly blocked

### 5) Review Like a Senior Engineer

Inspect for:
- business logic mismatches
- unsafe defaults / missing input validation
- hidden coupling and side effects
- migration/rollback risk
- missing tests for failure paths

### 6) Delivery Format

Return in this order:
1. what changed
2. proof (commands + results)
3. residual risks
4. next smallest improvement

## Non-Negotiables

- Do not claim success without executed validation.
- Do not hide uncertainty; state assumptions and risks explicitly.
- Do not optimize prematurely; first satisfy acceptance criteria.
- Prefer boring, maintainable code over clever code.

## Task Prompt Template

Use this template when starting work:

```text
Objetivo:
Contexto:
Critérios de aceite:
Restrições técnicas:
Riscos conhecidos:

Primeiro entregue plano + riscos.
Depois implemente em lotes pequenos.
No final rode validações e mostre evidências.
```

## Additional Reference

Read `references/review-checklist.md` before final review on medium/high-risk tasks.
