/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::math_u256`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::math_u256 {

    public fun add_check(
        arg0: u256,
        arg1: u256
    ): bool {
        abort 0
    }

    public fun checked_shlw(
        arg0: u256
    ): (u256, bool) {
        abort 0
    }

    public fun div_mod(
        arg0: u256,
        arg1: u256
    ): (u256, u256) {
        abort 0
    }

    public fun div_round(
        arg0: u256,
        arg1: u256,
        arg2: bool
    ): u256 {
        abort 0
    }

    public fun shlw(
        arg0: u256
    ): u256 {
        abort 0
    }

    public fun shrw(
        arg0: u256
    ): u256 {
        abort 0
    }

}
