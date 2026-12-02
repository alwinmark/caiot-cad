---
name: bdd-cycle
description: Implement behavior and review fixes using meaningful Red Green Refactor cycles.
---
Translate accepted scenarios into executable tests where feasible. Red: first provide minimal compilable/runnable interfaces, modules and stubs; run the test and demonstrate failure on the intended behavioral assertion, not missing imports or structure. Green: implement the smallest behavior that passes; temporary fakes may scaffold development but track them explicitly. Refactor: improve naming, cohesion and structure, rerun tests. Remove temporary fakes before review unless the task explicitly requires them; legitimate test doubles remain confined to tests. Never hardcode test-specific outputs as production behavior. Record actual commands, results and remaining limitations. For CAD use parameterized geometry assertions and independent measurements; do not claim physical validation from geometry.
