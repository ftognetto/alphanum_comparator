## [0.0.1] - 2020-05-30
* Initial commit

## [1.0.0] - 2020-06-01
* Added example

## [1.0.1] - 2020-06-01
* Added description

## [2.0.0] - 2021-03-05
* Migrated to null safety

## [2.0.1] - 2021-09-07
* Removed flutter dependency

## [2.0.2] - 2022-06-29
* Added compareNumFirst method

## [2.0.3] - 2025-03-06
* Upgrade dart version
* dart pub upgrade
* Changed _getChunk method

## [2.1.0] - 2026-12-26
* Added optional `descending` parameter to `compare`, `compareIgnoreCase`, `compareNumFirsts` and `sortList` (default `false`, ascending order unchanged)
* With `compareNumFirsts`, strings starting with a number stay first in descending order; only the order within each group is reversed

## [2.2.0] - 2026-12-26
* Added `isSorted` method to check whether a list of strings is already in ascending alphanum order
