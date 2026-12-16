# [Project] structure

## First working path
[User action] → [UI or entry point] → [logic] → [storage or integration] → [visible result]

## Affected files
| Path | Existing or new | Responsibility | Depends on |
| --- | --- | --- | --- |
| [path] | [status] | [one job] | [module] |

## Boundaries
- Source of truth [data owner]
- Contract [request, response and failure]
- Local and external data [what stays, what leaves]
- Decision [chosen approach and trade-off]

## Build order
1. [Prerequisite and verification]
2. [First working path and verification]
3. [Remaining behavior and regression check]

## Run
[Working directory, first setup, normal start and test commands]
