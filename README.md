# Alibaba Java Coding Guidelines Skill

Apply [Alibaba Java Coding Guidelines](https://github.com/alibaba/Alibaba-Java-Coding-Guidelines)
to Java projects with small, behavior-preserving changes.

This skill is meant for Codex-compatible agents that support local skills. It helps
an agent write, review, refactor, and fix Java code according to Alibaba's Java
style and engineering rules. P3C, PMD, IDE, and codescan findings are treated as
machine-readable hints for the same guideline set.

## Install

Clone the repository, then run:

```bash
./install.sh
```

By default, the installer copies the skill to both:

- `~/.agents/skills/alibaba-java-coding-guidelines`
- `~/.codex/skills/alibaba-java-coding-guidelines`

You can install to one target only:

```bash
./install.sh --only agents
./install.sh --only codex
```

## Use

Ask your agent to use the skill when writing, reviewing, refactoring, or fixing
Java code under Alibaba Java Coding Guidelines:

```text
Use $alibaba-java-coding-guidelines to review this Java module against Alibaba Java Coding Guidelines.
```

It also handles P3C/PMD/IDE/codescan reports and warnings such as:

- `AlibabaJavaComments`
- `AlibabaJavaConstants`
- `AlibabaJavaNaming`
- `AlibabaJavaException`
- `AlibabaJavaOop`
- `AlibabaJavaConcurrent`
- `MagicConstant`
- `ClassMustHaveAuthorRule`
- `LowerCamelCaseVariableNamingRule`

## What It Does

- Applies guideline areas from the official project: programming specification,
  exception and logs, MySQL, project structure, and security.
- Classifies issues as safe fixes, risk-bearing changes, false positives, or
  decisions that need user input.
- Applies the smallest behavior-preserving Java/XML/SQL/config/test change that
  satisfies the relevant rule.
- Protects public APIs, JSON fields, database mappings, serialization formats, and
  wire contracts unless compatibility is handled explicitly.
- Uses `references/rule-fixes.md` for official guideline areas and common scanner
  rule families.
- Encourages narrow validation such as module compile commands and targeted tests.

## Structure

```text
alibaba-java-coding-guidelines/
├── SKILL.md
├── agents/
│   └── openai.yaml
├── references/
│   └── rule-fixes.md
├── install.sh
├── LICENSE
└── README.md
```

## License

MIT
