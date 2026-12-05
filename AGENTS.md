# tide — agent notes

- Use `import tide` for Result composition. The `Result` type itself is
  `std/result`; tide re-exports it.
- Data transformations are value-first: `r.map(...)`, `r.flatMap(...)`,
  `r.mapErr(...)`, `r.orElse(...)`.
- Use `r.get(fallback)` from std/result; do not add `unwrapOr`.
- tide is a leaf: no `vessel`, `stratus`, `siphon` or `breeze` imports.
- Do not add `Option`, `Either`, `Future` or a monad framework without a
  real call site.
