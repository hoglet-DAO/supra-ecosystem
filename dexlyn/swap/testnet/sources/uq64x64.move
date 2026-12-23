/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::uq64x64`.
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
