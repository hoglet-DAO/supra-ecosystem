/// Interface extracted from Supra mainnet ABI for `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7::fa_type`.
/// Signatures only; all function bodies abort.
module dexlyn_aggregator::fa_type {

    struct FaType {
        dummy_field: bool,
    }

    #[view]
    public fun is_fa_type<T0>(): bool {
        abort 0
    }
}
