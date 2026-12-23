/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::rewarder`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::rewarder {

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
