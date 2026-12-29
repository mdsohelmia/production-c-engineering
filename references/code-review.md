# Production C Code Review Checklist

## Correctness
- Does the implementation meet stated requirements?
- Are state transitions and invariants explicit?
- Are boundary cases covered?
- Are return values and errors handled?

## Memory and lifetime
- Is every allocation checked?
- Is ownership clear?
- Are all resources released on every path?
- Are use-after-free, double-free, leaks, and out-of-bounds access prevented?
- Are arithmetic operations overflow-safe?

## Interfaces and ABI
- Are public APIs documented?
- Are nullability and length constraints clear?
- Is thread safety documented?
- Are ABI and serialization compatibility preserved?

## Concurrency
- Are data races prevented?
- Is lock ordering consistent?
- Are atomic memory orders justified?
- Is shutdown safe?
- Is reclamation safe?

## Security
- Is external input validated?
- Are secrets protected?
- Are paths, commands, and deserialization safe?
- Are resource limits enforced?

## Performance
- Is there a measured reason for optimization?
- Are benchmarks representative?
- Are tail latency and resource use considered?
- Is cache or NUMA tuning evidence-based?

## Testing and operations
- Are regression and failure tests included?
- Are diagnostics useful without leaking secrets?
- Are build and deployment instructions reproducible?
- Are limitations documented?

## Review outcome

Classify findings by severity, explain impact, and provide a concrete remediation. Do not approve unresolved critical correctness, security, or data-integrity defects.
