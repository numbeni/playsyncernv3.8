# Current Phase

## Active Phase

PS-03 — Accounts Backend and Frontend Integration

## Previous Completed Stage

PS-03D3 — Read-only Account API

## Previous Stage Status

APPROVED_AND_CLOSED

## Current Stage

PS-03D4 — Read-only Account Frontend Integration

## Current Sub-stage

PS-03D4-1 — Read-only Account Frontend Integration

## Current Status

PS-03D4-1 — READY_FOR_REVIEW

## Input Baseline

- PS-03D3 is closed and committed.
- The read-only Account API endpoints are implemented and verified.
- The OpenAPI contract and generated clients are the source of truth for read-only Account DTOs.
- Account mutations, Secret Reveal, Backup Code Reveal, and Customer Assignment writes remain disabled.

## Current Objective

Connect the Game Detail page to the read-only Account API, render the Account list and detail modal using only safe DTO fields, and verify the integration without enabling any Account mutations.

## Completed Work

- `GameDetailPage` now fetches `GET /api/games/{gameId}/accounts` via the generated `useListAccounts` hook.
- Added `AccountStatusBadge` with canonical Persian status labels.
- Added `AccountCardReadOnly` displaying safe fields: display number, account code, online ID, and status. Expanding a card fetches `GET /api/accounts/{accountId}/capacities`.
- Added `AccountDetailsReadOnly` modal using `GET /api/accounts/{accountId}` and `GET /api/accounts/{accountId}/capacities`.
- Implemented loading, empty, error, and retry states for the list, card capacities, and detail modal.
- Preserved backend ordering and do not re-derive status in the frontend.
- Create/edit/delete/secret/capacity-mutation controls are not shown or enabled.
- `formatApiError` now supports account and capacity resources.

## Restrictions

- Account mutation routes remain disabled (POST, PATCH, DELETE, status override, capacity finish/unfinish, Secret Reveal, Backup Code Reveal).
- Secret Reveal remains disabled.
- Customer Assignment writes remain disabled.
- No new schema or migration is required for this read-only frontend stage.
- No new dependencies were added.
- No manual edits to generated clients.
- No frontend tests were added because the frontend package does not have a test runner configured.

## Next Gate

PS-03D4-1 — Command Center review and authorization to commit.
