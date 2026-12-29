# Structure Layout and Optimization

## Goals

Reduce unnecessary memory footprint and improve locality without breaking correctness, alignment, ABI, persistence, or wire compatibility.

## Inspect the actual layout

Use:

    sizeof(struct type)
    _Alignof(struct type)
    offsetof(struct type, member)

Compiler ABI, target architecture, packing options, and member types affect layout. Never assume a layout is universal.

## Member ordering

Members with stricter alignment often create padding before or after them. Reordering can reduce padding, but only when:
- The structure is private or ABI changes are acceptable.
- No external binary format depends on its layout.
- No assembly, FFI, device, or kernel interface assumes offsets.
- Tests verify the new layout.

Example:

    struct request {
        uint64_t sequence;
        uint32_t length;
        uint16_t opcode;
        uint16_t flags;
    };

Compare actual `sizeof` and offsets before and after.

## Hot and cold fields

Consider splitting frequently accessed fields from rarely used metadata when:
- Hot-path code touches only a subset of fields.
- The split does not add excessive pointer chasing.
- Ownership and lifetime remain simple.
- Benchmarks show a benefit.

Do not split structures solely for aesthetic reasons.

## Cache lines and false sharing

Independent counters written by different cores can invalidate the same cache line. Consider per-thread counters or cache-line separation. Cache-line size is platform-dependent; 64 bytes is common but must not be treated as universal.

Use alignment facilities supported by the selected C standard and compiler. Verify allocation alignment as well as type alignment.

## Packed structures

Packed structures can cause unaligned accesses and portability problems. Use them only when an external ABI requires them and access is carefully controlled. Prefer explicit byte-level serialization.

## Bitfields

C bitfield layout, allocation order, and padding are implementation-defined. Do not use bitfields for portable network protocols, persistent formats, or hardware registers unless compiler and platform behavior are explicitly specified.

## Wire and disk formats

Never serialize a native structure by blindly writing its raw bytes when portability, versioning, or security matters. Encode fields explicitly with defined byte order, widths, validation, and version rules.

## Benchmarking

Measure:
- Structure size and array footprint.
- Cache misses and memory bandwidth.
- CPU cycles per operation.
- Throughput and tail latency.
- Allocation and copy costs.

Smaller is not always faster. Padding can improve alignment or avoid false sharing.
