## tide — composition helpers for `std/result`.
##
## The `Result` type itself lives in the standard library. tide adds the
## combinators that keep result pipelines linear without exceptions:
##
##   r.map(f)       transform Ok
##   r.flatMap(f)   chain a Result-returning operation
##   r.mapErr(f)    transform the error channel
##   r.orElse(other) fall back to another Result
##
## `unwrapOr` is intentionally absent: `r.get(fallback)` already does that.
## tide depends only on `std/result`; it knows nothing about HTTP, SQL or DI.
##
## Data transformations are value-first. HTTP effects are Exchange-first, but
## that belongs to Stratus/Breeze, not here.

import std/result
export result

proc map*[T, U, E](r: Result[T, E];
                   f: proc (v: T): U {.closure.}): Result[U, E] =
  case r
  of Ok(v): ok[U, E](f(v))
  of Err(e): err[U, E](e)

proc flatMap*[T, U, E](r: Result[T, E];
                       f: proc (v: T): Result[U, E] {.closure.}): Result[U, E] =
  case r
  of Ok(v): f(v)
  of Err(e): err[U, E](e)

proc mapErr*[T, E, F](r: Result[T, E];
                      f: proc (e: E): F {.closure.}): Result[T, F] =
  case r
  of Ok(v): ok[T, F](v)
  of Err(e): err[T, F](f(e))

proc orElse*[T, E](r: Result[T, E]; other: Result[T, E]): Result[T, E] =
  case r
  of Ok(_): r
  of Err(_): other
