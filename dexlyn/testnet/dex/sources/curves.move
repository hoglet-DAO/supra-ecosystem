/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::curves`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::curves {

    struct Stable {
        dummy_field: bool,
    }

    struct Uncorrelated {
        dummy_field: bool,
    }

    public fun assert_valid_curve<T0>() {
        abort 0
    }

    public fun is_stable<T0>(): bool {
        abort 0
    }

    public fun is_uncorrelated<T0>(): bool {
        abort 0
    }

    public fun is_valid_curve<T0>(): bool {
        abort 0
    }

}
