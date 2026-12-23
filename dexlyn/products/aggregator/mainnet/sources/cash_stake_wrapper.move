/// Interface extracted from Supra mainnet ABI for `0x0e2401cf34b8af8881c2ad64c431a273bf0399bb54922f7adbf30f9ca8ef5bd7::cash_stake_wrapper`.
/// Signatures only; all function bodies abort.
module dexlyn_aggregator::cash_stake_wrapper {

    public entry fun deposit<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun get_cash_vault_info(): (u64, u64) {
        abort 0
    }

    public fun get_cash_vault_info_asset<T0>(): (u64, u64) {
        abort 0
    }

    public entry fun redeem<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
