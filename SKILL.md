---
name: alibaba-java-coding-guidelines
description: Apply Alibaba Java Coding Guidelines to Java projects. Use when Codex is asked to write, review, refactor, or fix Java code according to Alibaba's Java style and engineering rules, including naming, constants, comments, OOP, collections, concurrency, exceptions, logging, MySQL, project structure, security, or when handling P3C/AlibabaJava/PMD/IDE scan findings such as AlibabaJavaComments, AlibabaJavaConstants, AlibabaJavaNaming, AlibabaJavaException, AlibabaJavaOop, MagicConstant, ClassMustHaveAuthorRule, or LowerCamelCaseVariableNamingRule.
---

# Alibaba Java Coding Guidelines

Use this skill to make Java code follow the Alibaba Java Coding Guidelines. The guidelines are the source of truth; P3C, PMD, IDE, and codescan warnings are machine-readable hints for the same rule set.

## Workflow

1. Identify the task type: new Java code, code review, refactor, or scan finding cleanup.
2. Inspect affected Java, XML mapper, SQL, config, and test files as needed.
3. Map issues to the guideline areas: programming specification, exception/logging, MySQL, project structure, or security.
4. Apply the smallest safe change that satisfies the guideline and follows local project style.
5. Preserve behavior, public APIs, serialization formats, DB schema, and wire contracts unless the user explicitly asks to change them.
6. Validate with the narrowest useful command, usually `mvn -pl <module> -am -DskipTests compile`; run targeted tests when behavior or tests changed.
7. Report unresolved guideline issues, false positives, suppressions, compatibility risks, and validation gaps.

## Fix Principles

- Treat Mandatory rules as must-fix unless they conflict with compatibility or framework contracts; call out Recommended and Reference rules when they are useful but not mandatory.
- Prefer semantic constants over inline literals flagged as magic values, using `private static final` near related constants.
- Rename private methods, local variables, and parameters to lowerCamelCase; rename constants to UPPER_SNAKE_CASE.
- For public APIs, JSON fields, database mappings, or serialized names, avoid renaming unless compatibility is handled.
- Add class Javadoc `@author` using the repository's existing author style when `ClassMustHaveAuthorRule` fires.
- Keep comments useful and current; do not add filler comments just to satisfy a warning.
- Avoid swallowing exceptions. Log useful context or rethrow with context, but avoid logging and rethrowing the same exception without a reason.
- For POJO boolean fields, avoid `isXxx` field names when changing is safe; keep external column or JSON names stable with annotations where needed.
- For SQL/ORM findings, only edit SQL, schema, or mapper contracts when the report explicitly targets them or the user asks for that scope.
- For security findings, avoid cosmetic changes; confirm the data flow and fix the unsafe boundary with validation, escaping, authorization, or least-privilege changes.

## Rule Mapping

When you need concrete rule-family guidance, read `references/rule-fixes.md`. It covers both official guideline areas and common `AlibabaJava*` scanner rule names.

## False Positives

P3C can misread newer Java syntax or framework conventions. For example, Java records may trigger lowerCamelCase warnings on generated constructor-like members. Prefer a narrow `@SuppressWarnings` with a short reason, or explain the false positive, instead of rewriting sound code into a weaker design.
