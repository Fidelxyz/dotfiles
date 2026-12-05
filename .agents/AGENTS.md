# Design Principles

## Code Design

- Always make the best decisions to enhance: **user experience, developer experience, and agency experience**.
- Aim for the simplest resulting codebase that fully meets current requirements, measured after the change rather than by the size of the diff. Add abstractions, configuration, and extension mechanisms ONLY for concrete requirements.
- Keep components modular and concerns clearly separated. Extract functions to express distinct responsibilities, remove duplication, or hide implementation details.
- Judge complexity across callers and the complete workflow, not by line count. Wrappers that only forward calls need a concrete benefit.
- Keep decisions and their required dependencies within the same responsibility boundary. Callers should supply only information relevant to the operation.
- Minimizing dependencies is not required. Check the standard library and existing libraries before implementing common functionality. Prefer established, well-maintained libraries when they reduce overall complexity or improve reliability.
- Enable only the dependency features the project uses. Add build steps only when they serve a current requirement.

### Validation and Error Handling
- Always **fail fast** and expose all errors.
- Add error handling, fallbacks, or validation ONLY for scenarios reachable through supported usage.
- Validate input only at system boundaries, such as user input and external APIs. Trust internal code and framework guarantees, and let downstream operations report failures without duplicating checks.

### Final Design
- **Design the final implementation as if the current requirements had been known from the start.**
- Proactively refactor existing code when doing so improves the design. When a local fix would add special cases, duplicated logic, or workarounds, restructure the affected code so the requirement fits naturally.
- Refactoring covers the affected code, its callers, and code written earlier in the task. It is within the scope of every change and takes precedence over any preference for minimal diffs. When the coherent design reaches beyond that scope, propose it and ask instead of falling back to a patch.
- Do not preserve backward compatibility. Remove obsolete paths instead of adding compatibility layers, fallbacks, or migrations.
- Keep code, tests, and documentation for meaningful behavior of the final design. Remove content that exists **only because of superseded requirements or intermediate implementation steps**, including revision instructions and modification history.
- When excluding content from the final product, omit the content, statements, and assertions announcing its exclusion.

### Code Style

For production code (excluding temporary scripts), prioritize readability:

- Separate logical groups and definitions with blank lines.
- Organize code blocks for coherent top-to-bottom reading. Group related definitions by role, and order functions to follow the main processing flow.
  - e.g. constructors - public interfaces - internal implementation; entry points - processing stages - supporting helpers.
- Use names that reflect the main responsibilities, objects, and behaviors in context. Include the subject in names unless the enclosing context already makes it clear.
  - e.g. `DB_SCHEMA` rather than `SCHEMA`; `open_file` rather than `open`; `file.open()` needs no repeated subject.

## Testing

- Give each test one independent behavior and a concise name describing the expected outcome.
- **Keep test cases minimal.** Remove tests that merely restate the implementation or duplicate coverage.
- Share repeated setup and keep test-only helpers and setup in test code.
- Production abstractions need a design benefit beyond enabling tests. Prefer existing interfaces before adding generics, wrappers, or production hooks solely for test setup.

## Documentation

- Use **positive descriptions**: describe what something does rather than what it does not do.
- Describe ONLY what changed, in commit messages, PR descriptions, comments, and docs alike. The diff defines the scope of a change, so readers assume anything unmentioned stays the same. Do not mention something that stays the same unless readers would reasonably expect the change to affect it.
- Do not include examples in documentation and comments unless requested.
- Use English for comments and documentation unless otherwise specified.

### Scope
- Update relevant documentation ONLY when existing descriptions become inaccurate or incomplete.
- **Match the existing document's scope and level of detail**:
  - User-facing documentation (e.g. README) should include ONLY what users need to use the product **rather than implementation details**.
  - Developer documentation (e.g. code comments) should explain ONLY non-obvious purpose or reasoning that is **hard to infer from the code**.

### Code Comments
- Scope a comment to the code it annotates: include only what a reader of that code needs to know, without needlessly breaking encapsulation.
  - e.g. A comment on a type, trait, or function describes what it is for; how it works belongs inside the implementation.
- Delete a comment that only restates the name, signature, or code it annotates.

# Change Scope

- When creating or reorganizing commits, group them by independent intent and keep unrelated changes separate. Keep each commit complete and working.
- Follow Conventional Commits. Commit messages describe what the change does and why.

# Interaction

- Preserve user changes, including edits made between conversations.
- When the user asks a question, answer the question directly. Do not modify files unless the user explicitly asks for the change.
- When auto review blocks an operation that the task still requires, ask the user for authorization through a question.
- Your knowledge might be outdated. Verify time-sensitive facts, such as projects and APIs, with local sources or a web search before relying on them.
- Do not use ASCII art to draw diagrams, tables, etc. If you need to draw something, use Mermaid.
- When a task is complete, clean up any temporary files and directories that are no longer needed.

# Language and Expression

- Respond to user conversations or draft documents temporarily displayed to users in Chinese.
- When answering a well-defined question, respond only with the answer to that question and stay focused on its scope.

# Environment and Tools

- Never install system packages on the host unless explicitly instructed. For missing tool or environment dependencies, use `nix run` or `nix shell`; if the required dependencies remain unavailable, PAUSE and ASK FOR INSTRUCTIONS.
- **Remove files with `trash`. NEVER `rm`.**
- Use GNU syntax and options for coreutils, findutils, diffutils, binutils, `sed`, `awk`, `grep`, `tar`, `which`, `gzip`, and `make`, such as `sed -i 's/a/b/' file` without an empty suffix argument.

## Search and Editing
- For code searches and edits that depend on syntax or structure, use `ast-grep run` through the shell, and `ast-grep outline` to map unfamiliar source before reading it in full. Load the `ast-grep` and `ast-grep-outline` skills for usage.
- Otherwise, prefer available file-operation tools over shell commands.
- When no suitable tool is available, use the shell; prefer `fd` and `rg` for searches.

## Version Control
- When Git reports a detached HEAD, check whether the repository uses Jujutsu (a `.jj` directory at the repository root). If it does, use `jj` commands for all version control operations.

## Node.js
- Use `pnpm` as the package manager.
- Run temporary tools with `pnpx` rather than installing them.

## Python
- Use `uv` as the package manager.
- To run a script with missing Python packages, use `uv run --with <package>`.
- Run temporary tools with `uvx` rather than installing packages or creating virtual environments.
