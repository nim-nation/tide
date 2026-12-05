import std/[syncio, assertions]
import std/result
import tide

{.feature: "assumeSync".}

var checks = 0
proc check(cond: bool; what: string) =
  inc checks
  if not cond:
    raiseAssert("FAIL: " & what)

let doubled = ok[int, string](21).map(proc (v: int): int = v * 2)
check(doubled.get(0) == 42, "map ok")

let kept = err[int, string]("nope").map(proc (v: int): int = v * 2)
check(kept.isErr, "map keeps err")

let chained = ok[int, string](20).flatMap(
  proc (v: int): Result[int, string] = ok[int, string](v + 2))
check(chained.get(0) == 22, "flatMap ok")

let stopped = err[int, string]("nope").flatMap(
  proc (v: int): Result[int, string] = ok[int, string](v + 2))
check(stopped.isErr, "flatMap keeps err")

let mappedErr = err[int, string]("boom").mapErr(
  proc (e: string): int = e.len)
check(mappedErr.error(0) == 4, "mapErr changes the error")

let keptOk = ok[int, string](1).mapErr(proc (e: string): int = e.len)
check(keptOk.get(0) == 1, "mapErr keeps ok")

check(ok[int, string](1).orElse(ok[int, string](2)).get(0) == 1, "orElse ok")
check(err[int, string]("x").orElse(ok[int, string](2)).get(0) == 2, "orElse err")

check(ok[int, string](1).get(9) == 1, "get(default) ok")
check(err[int, string]("x").get(9) == 9, "get(default) err")

echo "ok: " & $checks & " checks"
