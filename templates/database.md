# [Feature] data model

## Required access
[Who creates, reads, changes and deletes each record?]

## Table [name]
| Column | Type | Null | Default | Key or rule |
| --- | --- | --- | --- | --- |
| [name] | [type] | [yes/no] | [value] | [PK, FK, unique or check] |

## Relationships and queries
- [Parent] → [child], [cardinality], [delete behavior]
- Common read [owner filter, sort, pagination and supporting index]
- Write [validation, transaction boundary and concurrent changes]

## Migration and verification
- Current schema [verified source]
- Change order [backup, DDL, backfill, application changes]
- Checks [row count, duplicate handling, ownership, missing parent]
- Recovery [rollback or restore procedure and verification]
