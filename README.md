# zxcksharks' FNF Bug Reports
Hello! :3

This repository is meant to aid contributors and developers in bugfixing and troubleshooting @zxcksharks' reported issues by providing an easy, straightforward resource for replication.

> [!IMPORTANT]
@zxcksharks is on Linux - specifically Artix Linux, on KDE Plasma. Primarily on Wayland, but sometimes runs FNF on X11 for Window Manipulation.

This will continuously be updated when necessary, and fixed issues may move to different branches.\
Ciao! ^w^n

<!-- I used https://www.tablesgenerator.com/markdown_tables for this, thank you! -->
## Documentation
|             Test             |         Type        |                                                       Description                                                      |   Trigger   |
|:----------------------------:|:-------------------:|:----------------------------------------------------------------------------------------------------------------------:|:-----------:|
|         `a_setters_1`        |   HScript + CPPIA   | Segmentation fault when HScript triggers CPPIA setter several times.<br>Seemingly inconsistent; contact for more info! | `SHIFT + 1` |
|          `b_enums_2`         |   HScript + CPPIA   | HScript cannot use CPPIA enums with parameters.                                                                        | `SHIFT + 2` |
|  `z_compile/a_json2object_1` |  CPPIA compilation  | `json2object` uses a blacklisted class when generating array writers, which is erroneously compiled into CPPIA         |   Compile   |
| `z_syntax/a_wildcardcatch_1` | HScript compilation | HScript does not support wildcard catches.                                                                             |   Load mod  |