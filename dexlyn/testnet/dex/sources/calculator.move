/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::calculator`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::calculator {

    struct CalculatedSwapResult has key {
        data: dexlyn_swap::pool::CalculatedSwapResult,
    }

    public fun calculate_swap_result(
        arg0: &signer,
        arg1: address,
        arg2: bool,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

}
