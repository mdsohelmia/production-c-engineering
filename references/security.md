# Secure C Engineering

## Threat model

Identify trust boundaries, attacker-controlled inputs, privileges, secrets, resource limits, and failure impact. Apply controls proportionate to the threat.

## Input validation

Validate:
- Pointer and length combinations.
- Numeric ranges and conversions.
- String termination and encoding.
- Array counts and offsets.
- Protocol versions and message lengths.
- File paths and permissions.
- Allocation sizes and resource consumption.

## Common defect classes

Review for:
- Buffer overflows and out-of-bounds access.
- Integer overflow, underflow, and truncation.
- Format-string vulnerabilities.
- Command injection and path traversal.
- Use-after-free and double-free.
- Uninitialized memory.
- Unsafe deserialization.
- Race conditions and TOCTOU.
- Resource exhaustion.
- Information disclosure.

## Secure APIs

Prefer length-aware interfaces. Avoid shell invocation with untrusted strings. Use safe process APIs and explicit argument arrays where possible. Validate paths after canonicalization and enforce directory boundaries.

## Secrets and logging

Never log credentials, tokens, private keys, or sensitive payloads. Use established secret-management mechanisms. Minimize secret lifetime in memory where practical.

## Hardening

Use supported compiler and linker hardening options, stack protection, PIE, RELRO, and fortification where appropriate. Confirm compatibility with target toolchains and deployment environment.

## Review sources

Use SEI CERT C and platform-specific security guidance. Document accepted risks and residual limitations.
