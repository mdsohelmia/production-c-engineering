# Concurrency Engineering

## Design first

Define thread ownership, shared state, synchronization, shutdown, cancellation, and reclamation before implementation.

## Data races

All conflicting concurrent accesses must be synchronized or use valid atomic operations. `volatile` does not provide inter-thread synchronization.

## Mutexes

- Keep critical sections short.
- Define a global lock ordering.
- Avoid callbacks while holding locks unless explicitly safe.
- Do not perform blocking I/O under locks without a clear reason.
- Handle lock acquisition and shutdown errors.

## Atomics

Use atomics only when their semantics are understood. Select memory ordering based on a documented happens-before requirement. Do not default to relaxed ordering without proving correctness.

## Lifetime and reclamation

A pointer must not be freed while another thread can access it. Choose and document an approach such as mutex-protected ownership, reference counting, epochs, hazard pointers, or another suitable reclamation strategy.

## False sharing

Avoid placing independently updated per-thread state on the same cache line when profiling identifies cache-line contention. Use per-thread counters and aggregate outside hot paths where possible.

## Shutdown

Define how new work is rejected, in-flight work completes or cancels, worker threads stop, and resources are reclaimed. Test shutdown under load.

## Testing

Use ThreadSanitizer where supported, stress tests, deterministic scheduling aids where available, and failure injection. A clean sanitizer run does not prove absence of concurrency defects.
