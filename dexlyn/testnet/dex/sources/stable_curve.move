/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::stable_curve`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::stable_curve {

    public fun coin_in(
        arg0: u128,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: u128
    ): u128 {
        abort 0
    }

    public fun coin_out(
        arg0: u128,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: u128
    ): u128 {
        abort 0
    }

    public fun lp_value(
        arg0: u128,
        arg1: u64,
        arg2: u128,
        arg3: u64
    ): u256 {
        abort 0
    }

}
