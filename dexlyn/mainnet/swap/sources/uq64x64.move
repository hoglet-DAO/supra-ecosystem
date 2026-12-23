/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::uq64x64`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::uq64x64 {

    struct UQ64x64 has copy, drop, store {
        v: u128,
    }

    public fun compare(
        arg0: &dexlyn_swap::uq64x64::UQ64x64,
        arg1: &dexlyn_swap::uq64x64::UQ64x64
    ): u8 {
        abort 0
    }

    public fun decode(
        arg0: dexlyn_swap::uq64x64::UQ64x64
    ): u64 {
        abort 0
    }

    public fun div(
        arg0: dexlyn_swap::uq64x64::UQ64x64,
        arg1: u64
    ): dexlyn_swap::uq64x64::UQ64x64 {
        abort 0
    }

    public fun encode(
        arg0: u64
    ): dexlyn_swap::uq64x64::UQ64x64 {
        abort 0
    }

    public fun fraction(
        arg0: u64,
        arg1: u64
    ): dexlyn_swap::uq64x64::UQ64x64 {
        abort 0
    }

    public fun is_zero(
        arg0: &dexlyn_swap::uq64x64::UQ64x64
    ): bool {
        abort 0
    }

    public fun mul(
        arg0: dexlyn_swap::uq64x64::UQ64x64,
        arg1: u64
    ): dexlyn_swap::uq64x64::UQ64x64 {
        abort 0
    }

    public fun to_u128(
        arg0: dexlyn_swap::uq64x64::UQ64x64
    ): u128 {
        abort 0
    }
}
