# tide

Composición de `Result` para Nimony. El tipo vive en `std/result`; `tide`
agrega los combinadores que mantienen los pipelines lineales.

## API

```nim
import tide

let doubled = ok[int, string](21).map(proc (v: int): int = v * 2)
let fallback = err[int, string]("nope").orElse(ok[int, string](7))
```

- `map`: transforma el valor de `Ok`.
- `flatMap`: encadena una operación que devuelve otro `Result`.
- `mapErr`: transforma el canal de error.
- `orElse`: usa otro `Result` si el actual es `Err`.

`unwrapOr` no existe a propósito: `r.get(fallback)` ya hace eso.

## Regla

`tide` depende solo de `std/result`. No conoce HTTP, SQL ni DI.
Si una helper necesita dos de `vessel`, `stratus` y `siphon`, no va acá.

No es un clon de `mo`. Empezamos con `Result`; `Option`, `Either` o
`Future` se agregan solo cuando aparezca un uso real.

## Tests

```sh
cd tide
NIMONY=$HOME/Scripts/nimony/bin/nimony ./run-tests.sh
```
