# Backend quality review / 后端优化检查

Base: `a06bdd9` (Next Era master). This change keeps ABI v2, public calculator
method names, UI and feature set intact. New input limits are deliberate
resource safeguards; failed/nonconvergent calculations now report failure
rather than an apparently successful number.

## Findings and remediation

| Area | Issue | Remediation |
| --- | --- | --- |
| C expression compiler | Invalid operand ordering, comma/arity and adjacent literals; incorrect unary/power behavior | Central RPN emitter, explicit grammar state, unary/power/postfix precedence |
| C and Dart function evaluation | Recursive user functions or exponential expansion; deleted C function slots exhausted registry | Bounded evaluation, shared Dart compiled bodies, reused C slots |
| C cache | Incorrect victim selection effectively disabled the intended four-entry LRU | Prefer unoccupied slot, otherwise oldest |
| ABI | Error buffer shared by contexts on a thread; stale/empty failures; ODE output count on invalid calls | Context-local diagnostic, explicit argument/buffer statuses and count reset |
| Numerical calculus | Unconverged bisection/integration reported success, poles could be returned as roots, reversed integration inconsistent; RK4 could output overflow | Residual checks, true brackets and interior scanning, signed integrals, Richardson derivatives, finite RK4 outputs |
| Sparse and convolution | Python rectangular SpMV allocated by columns, JNI ignored error status, dense/grid multiplication could overflow, insertion sort quadratic on long rows, convolution scanned invalid indices | Correct sizes, length and range checks, cleanup, sorted COO → CSR, valid overlap loop |
| Flutter backends | Native syntax subset silently lost extended functions; heavy FFI blocked UI isolate | Normalize and route unsupported language to Dart, independent worker contexts for integral/root/RK4/large arrays |
| Dart expression / calculus | Custom function names changed to multiplication; unary precedence differed; nth derivative repeated samples exponentially | Name-aware normalization, bounded parsing and evaluation, finite-difference table |
| Statistics | Flutter chi-square density normalization, zero-lambda Poisson, fixed quantile bracket; legacy Python Gamma overflow and t-tail clipping; repeated discrete CDF sums | Log-space formulas, incomplete beta/gamma identities, dynamic bounded quantile search |
| Finance and probability | Tiny-rate amortization lost precision; clipped impossible probabilities and false IRR success | Stable loan denominator, valid event constraints, residual verification |
| Legacy Web | Reparsed every sample, accepted malformed numbers and arbitrary built-in arity | Bounded AST cache, strict numeric parse and dispatch, same precedence |
| Plot sampling | Short arrays could cause index exceptions, smooth curves repeatedly queried, small budgets exceeded | Length checks, stop unchanged passes, preserve undefined midpoint gaps |

## Executed verification

- GCC C11, `-Wall -Wextra -Wpedantic -Werror -O2` with Release assertions.
- C regression smoke test: grammar, domains, array gaps, error isolation,
  root failure, signed integral, RK4, recursion, base conversion, CSR, CG,
  convolution. AddressSanitizer + UndefinedBehaviorSanitizer also passed with
  local leak checking disabled (host ptrace restriction).
- Python regression suite includes 1,000 seeded random arithmetic expressions,
  native rectangular SpMV, invalid numerics, finance, probability and NumPy
  distribution tail/large-parameter vectors.
- Node.js legacy Web parser regressions, Python syntax compilation, and 35
  repository hygiene assertions.
- Flutter/Dart SDK, Android NDK and full JDK unavailable on local host; new
  tests are wired into the existing workflow, not marked as locally passed.

## Microbenchmarks

Compared the original base and modified C shared libraries, GCC C11 -O2,
same Linux host, median of five runs via Python ctypes. These are narrowly
selected workloads, not application/frame-rate measurements.

| Workload | Before (ms) | After (ms) |
| --- | ---: | ---: |
| 18,000 values convolved with 5 values | 304.296 | 0.045 |
| COO → CSR, 25,000 entries in one reverse-sorted row | 189.859 | 1.658 |
| 50,000 scalar calls cycling four expressions | 24.415 | 16.751 |

Long-kernel convolution remains O(n*m); resource limits reject excessive
work. The CSR change uses an additional temporary COO buffer to avoid
quadratic sorting. Order-12 Dart finite differences now sample 13 unique
points instead of 4,096 recursive leaf evaluations (not a measured speedup).

## Remaining validation / follow-up

- Run Flutter analyzer / tests / Web build and native FFI integration tests on
  the configured CI SDK; run Android JNI compilation and actual device tests.
- Audit and benchmark high-degree matrix/interpolation methods, special-function
  extreme tails, UI responsiveness, and numerical accuracy across OS/architectures.
- The legacy process-wide C custom-function and history registries still require
  an explicit concurrency/ownership redesign if simultaneous mutation and
  evaluation are needed; Flutter's FFI contexts do not share pointers across isolates.
- Existing ABI is double precision, not arbitrary-precision scientific arithmetic.
  No universal precision or all-platform speedup is claimed.
