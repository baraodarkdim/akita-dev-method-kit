# Review Checklist

Use this checklist before declaring completion.

## Correctness

- Requirement coverage is complete.
- Edge cases are handled (null/empty/timeout/retry/error).
- Backward compatibility is preserved or explicitly broken with justification.

## Security

- Inputs are validated and sanitized.
- Sensitive data is not logged.
- Auth/authz checks are enforced where needed.

## Reliability

- Error paths return actionable messages.
- Retries/timeouts are bounded.
- Side effects are idempotent where applicable.

## Observability

- Logs are useful and not noisy.
- Metrics/tracing hooks exist for critical flows (if project supports).

## Testing

- Happy path and at least one failure path are tested.
- Regressions for modified behavior are covered.
- Test names communicate intent.

## Change Safety

- Migration impact reviewed (if schema/data touched).
- Rollback path exists for risky changes.
- Blast radius is documented.
