# C Performance Engineering

## Measurement discipline

1. Define workload and success metrics.
2. Establish a reproducible baseline.
3. Profile before editing.
4. Identify the dominant bottleneck.
5. Form a measurable hypothesis.
6. Make a focused change.
7. Repeat the same benchmark.
8. Check correctness and regressions.
9. Record environment and results.

## Metrics

Measure relevant dimensions:
- Throughput and operations per second.
- P50, P95, P99, and maximum latency.
- CPU cycles and instructions.
- Cache misses and branch misses.
- Memory bandwidth and footprint.
- Allocation frequency and contention.
- Lock wait time.
- I/O utilization and queue depth.
- NUMA locality.

## Common techniques

- Reduce unnecessary copies.
- Reuse buffers when lifetime permits.
- Use pools for high-frequency allocations when beneficial.
- Improve data locality.
- Reduce contention and shared mutable state.
- Batch operations when latency requirements permit.
- Avoid expensive work in hot paths.
- Use compiler optimization flags appropriate to release builds.

## Cautions

- Do not trade correctness for benchmark gains.
- Do not compare different workloads or environments.
- Do not rely only on average latency.
- Do not assume fewer instructions means faster execution.
- Do not apply cache alignment or prefetching without evidence.
- Do not publish benchmark claims without methodology.
