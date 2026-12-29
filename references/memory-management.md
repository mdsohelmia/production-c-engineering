# Memory Management

## Ownership model

Every resource must have one clearly defined owner responsible for release. Document borrowed pointers and ownership transfer.

For each API, specify:
- Whether input pointers are borrowed or consumed.
- Whether returned pointers are owned by the caller.
- How long borrowed data remains valid.
- Which function releases each resource.
- Whether the API is safe under concurrent use.

## Allocation

- Check allocation results.
- Check multiplication and addition overflow before allocation.
- Initialize objects before reading fields.
- Prefer `sizeof(*ptr)`.
- Avoid zero-size allocation assumptions.
- Keep allocation and deallocation families matched.
- Clean up partially initialized objects.

Example overflow-safe array allocation:

    if (count > SIZE_MAX / sizeof(*items)) {
        return ERROR_OVERFLOW;
    }

    items = calloc(count, sizeof(*items));
    if (items == NULL) {
        return ERROR_OUT_OF_MEMORY;
    }

## Lifetime

Avoid:
- Returning addresses of local variables.
- Retaining pointers after owner destruction.
- Double-free and use-after-free.
- Freeing memory while another thread may access it.
- Relying on undocumented allocator behavior.

## Pools and arenas

Use pools or arenas when allocation frequency, latency, fragmentation, or bounded memory requirements justify them. Define capacity, exhaustion behavior, reset semantics, object destructors, and thread ownership.

## DMA and hardware

Ordinary `malloc` memory is not automatically suitable for DMA. Use platform or device APIs that provide required alignment, pinning, mapping, and IOMMU behavior. Follow device-specific lifetime and synchronization requirements.

## NUMA

Allocate memory close to the CPU or device that uses it when measurements show locality matters. Avoid assuming one placement policy works across all systems.

## Validation

Use AddressSanitizer, Valgrind where suitable, static analysis, allocator diagnostics, and stress tests. Exercise failure paths and repeated lifecycle operations.
