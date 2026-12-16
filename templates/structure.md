# [Project] structure

## First working path
[Input or action] → [entry point] → [logic] → [output or state change]

## Affected files
| Path | Existing or new | Responsibility | Depends on |
| --- | --- | --- | --- |
| [path] | [status] | [one job] | [module] |

## Boundaries
- Source of truth [data owner]
- Contract [request, response and failure]
- Local and external data [what stays, what leaves]
- Impact [callers, stored formats and compatibility]
- Decision [chosen approach and trade-off]

## Build order
1. [Prerequisite and verification]
2. [First working path and verification]
3. [Remaining behavior and regression check]

## Run
[Working directory, first setup, normal start and test commands]
