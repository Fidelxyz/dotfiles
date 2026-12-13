---
name: design-and-implement
description: Complete coding and refactoring tasks through architecture design,
  implementation signature design, test signature design, and implementation,
  waiting for user direction between stages. Use when the user wants to review
  the design at each stage before implementation.
disable-model-invocation: true
metadata:
  opencode/autoinvoke: false
---

# Design and Implement

Complete the following four stages in order. Between stages, end the response and wait for explicit user direction before continuing.

## Stage 1: Design the Architecture

Design and explain the architecture for the task. Design the final architecture as if the current requirements had been known from the start. Proactively refactor existing code when doing so improves the design.

## Stage 2: Design the Implementation Signatures

Use the confirmed architecture to design related declarations. Cover implementation code, including functions, methods, types, and structure fields. Keep decisions and their dependencies within the same responsibility boundary. Callers should provide only information relevant to the operation.

List all declarations to add, remove, or change, grouped by logical structure. Show declarations in code blocks. Identify the source filename in a comment inside each code block.

> Example:
>
> ```typescript
> // src/config.ts
> type Options = { strict: boolean };
> function readConfig(path: string, options: Options): Config;  // added
> function parseConfig(text: string, options: Options): Config;  // modified
> function loadConfig(config: Config): boolean;  // renamed from `load`
> // function unloadConfig(config: Config): boolean;  // removed
> ```

For each related file, derive the declaration order for coherent top-to-bottom reading, independent of its existing order: group related definitions by role, and order functions to follow the main processing flow, e.g. constructors - public interfaces - internal implementation; entry points - processing stages - supporting helpers. Reorder every existing declaration whose position differs from the derived order.

Show the complete declaration order, connecting declarations with →, and state the reason in terms of the roles and processing flow that determine it. Bold changed declarations and label additions, removals, modifications, or reorders. Group nested members under their enclosing type while uninvolved internal members may be omitted. Organize declarations into logical groups and collapse unchanged groups.

> Example:
>
> `src/config.ts`:
>
> `Config` → `Options` → **`readConfig` (added)** → **`parseConfig` (modified)** → **`loadConfig` (renamed)** → **~~`unloadConfig`~~ (removed)** → `saveConfig`

## Stage 3: Design the Test Signatures

Use the confirmed architecture and implementation signatures to design related tests. Give each test one independent behavior and keep test cases minimal. After designing the tests, review them and remove tests that duplicate coverage or merely restate the implementation.

List test declarations to add, remove, or change, grouped by logical structure. Include test helpers and fixtures whose declarations change. Follow the same rules and format as stage 2, including deriving the declaration order of each test file.

## Stage 4: Implement

Implement the confirmed design with two separate subagents under the same working tree: one writes the implementation code and the other writes the tests. Give each subagent the corresponding confirmed design, declaration orders, and scope, and instruct it not to read the other's code. Make documentation changes yourself.

After both subagents finish, review the diff against the confirmed design, run the tests, and fix each mismatch between the implementation and the tests at its cause by sending follow-up instructions to the responsible subagent. Also compare and fix the mismatches between the declaration order of each changed file and the confirmed order.

When additional signature changes are needed within the confirmed architecture and task scope, proceed and record the reasons. For each file that gained declarations during implementation, derive and adjust their order again with the stage 2 rules. When the architecture or task scope needs to change, return to the corresponding design stage and wait for user direction.

After implementation, review and report the result, every signature, and any order change beyond the final confirmed stage 2 and stage 3 designs.
