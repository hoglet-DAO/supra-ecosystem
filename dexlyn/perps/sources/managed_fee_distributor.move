/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::managed_fee_distributor`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_fee_distributor {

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
