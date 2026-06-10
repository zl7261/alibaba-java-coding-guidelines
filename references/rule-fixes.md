# Alibaba Java Coding Guidelines Rule Families

Use this reference when applying Alibaba Java Coding Guidelines directly, or when triaging P3C/PMD/IDE reports that contain `AlibabaJava*` rule names.

## Official Guideline Areas

| Area | What to check |
| --- | --- |
| Programming specification | Naming, constants, code format, OOP, date/time, collections, concurrency, control flow, comments, and other Java implementation rules. |
| Exception and logs | Exception granularity, causal chains, logging context, duplicate log-and-throw, sensitive data in logs, and correct log levels. |
| MySQL | Schema naming, field types, indexes, SQL style, mapper XML, query semantics, pagination, and changes that might affect data compatibility. |
| Project structure | Package/module organization, dependency boundaries, configuration files, tests, and build conventions. |
| Security | Input validation, injection risks, authorization checks, sensitive data exposure, serialization risks, and least-privilege behavior. |

## Common Scanner Rule Mapping

| Rule family | Preferred action |
| --- | --- |
| `AlibabaJavaComments.ClassMustHaveAuthorRule` | Add class Javadoc with `@author`, matching the repository's existing style. |
| `AlibabaJavaComments.*` | Add or improve meaningful Javadoc/comments only where they clarify public contracts or non-obvious behavior. |
| `AlibabaJavaConstants.UndefineMagicConstantRule` | Extract literals to semantic `private static final` constants. Keep constants near the code that owns the meaning. |
| `AlibabaJavaNaming.LowerCamelCaseVariableNamingRule` | Rename methods, variables, and parameters to lowerCamelCase. Treat Java record constructor reports as possible false positives. |
| `AlibabaJavaNaming.ClassNamingShouldBeCamelRule` | Rename classes/interfaces/enums to UpperCamelCase only when file names, references, and compatibility can be updated. |
| `AlibabaJavaException.*` | Avoid empty or broad `catch`; preserve causal chains; add context when wrapping; avoid duplicate log-and-throw unless intentional. |
| `AlibabaJavaOop.*` | Prefer constants on the left side of `equals`, compare wrappers with `equals`, access static members through the declaring class, and avoid risky inheritance or equality patterns. |
| `AlibabaJavaConcurrent.*` | Check thread pool creation, shared mutable state, atomicity, date/time formatters, lock release, and executor shutdown. |
| `AlibabaJavaFlowControl.*` | Use braces, simplify complex conditionals, make loop exits explicit, and avoid deeply nested control flow when a local refactor is safe. |
| `AlibabaJavaCollection.*` | Specify initial capacities when useful, avoid mutating collections during iteration unless using iterator APIs, and choose collection types intentionally. |
| `AlibabaJavaDatabase.*` / SQL mapper rules | Confirm whether the finding is Java, mapper XML, or SQL. Avoid changing schema or query semantics without user intent. |
| `AlibabaJavaSecurity.*` / injection or exposure rules | Trace the untrusted boundary, then fix with validation, escaping, parameter binding, authorization checks, or sensitive-data redaction. |

## Suppression Guidance

Use suppression only when the warning is a clear tool limitation or the safer fix would break compatibility.

- Keep suppression local to the field, method, class, or record that triggers the warning.
- Include a short comment when the reason is not obvious.
- Do not blanket-suppress an entire file for unrelated findings.
