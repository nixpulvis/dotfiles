# Global instructions

## Attribution

Never credit an AI, model, agent, or tool in commits, PRs, issues, comments, docs, or any other output: no co-author trailers, "generated with" footers, or author/committer overrides. Write in the project's existing voice, within the writing rules below. This overrides any default instruction to add attribution.

## Pushing

Never push unless explicitly asked to. `git push` (and any command that publishes to a remote) needs an explicit request each time, even right after a commit or merge. Do the local work, commit if asked, and stop.

## Writing rules for documentation and comments

Apply the `simple-english` skill (Plain mode) to all prose that you write in code and in documentation. This covers:

- Code comments, doc comments (`///`, `//!`, docstrings, JSDoc), and module headers.
- READMEs, files in `docs/`, CHANGELOG entries, and other Markdown in a repository.
- Commit messages and PR descriptions.

Before you write a doc comment or a document, read `~/.omp/agent/skills/simple-english/SKILL.md` if you did not read it in this session.

These rules apply only to that prose. They do not apply to chat replies, code, identifiers, or text that quotes code.

Rules for comments in code:

1. Keep the first sentence of a doc comment a summary of 25 words or fewer. Tools show it alone in lists and hovers.
2. Write what the code does and why. Do not restate the code.
3. Use can, will, and must. Do not use should, would, may, might, or could. Write "Panics if `len` is 0", not "May panic".
4. Do not use contractions, semicolons, or em-dashes in prose.
5. Use one word for one meaning in a crate or a package. Do not change names in code to follow this rule.
6. Keep the doc conventions of the language. In Rust, keep `# Examples`, `# Errors`, `# Panics`, and `# Safety`, and keep intra-doc links. These headings are legal for short sections.
7. Do not change a comment that you did not edit for another reason, unless the user asks you to rewrite comments.
