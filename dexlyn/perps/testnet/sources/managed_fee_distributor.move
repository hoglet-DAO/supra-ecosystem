/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::managed_fee_distributor`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_fee_distributor {

    public entry fun collect_protocol_fees<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_accumulated_protocol_fees<T0>(): u64 {
        abort 0
    }

    public entry fun initialize<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_dev_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_lp_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_stake_weight<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun withdraw_fee_dev<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun withdraw_fee_stake<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
