# ADR 0001: canonical catalog and profiles

- Status: Accepted
- Date: 2026-07-16

## Context

The product input describes 28 revised concepts and 11 additional concepts, then proposes a profile structure. The official roadmap renames `Beta Tweaks Config` to `Better Beta Profiles` and fixes a different implementation order.

## Decision

The input feature and exclusion lists remain the canonical product scope. `Better Beta Profiles` is the roadmap name and documented evolution of `Beta Tweaks Config`, not a silent 40th module. Catalog source order and roadmap implementation order are recorded separately. Preservation, optional QoL, and opt-in Backports remain distinct.

## Consequences

Future refinements must preserve the original lists or explicitly change them in a new ADR. Better Beta Profiles cannot become a mandatory core dependency.
