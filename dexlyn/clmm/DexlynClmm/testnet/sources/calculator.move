/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::calculator`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::calculator {

    struct CalculatedSwapResult has key {
        data: dexlyn_clmm::pool::CalculatedSwapResult,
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
