/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::rewarder`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::rewarder {

    public fun collect_rewarder_for_one(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address
    ) {
        abort 0
    }

    public fun collect_rewarder_for_three(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: address,
        arg5: address
    ) {
        abort 0
    }

    public fun collect_rewarder_for_two(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: address,
        arg4: address
    ) {
        abort 0
    }
}
