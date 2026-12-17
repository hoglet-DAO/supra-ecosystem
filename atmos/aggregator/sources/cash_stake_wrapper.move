/// Interface extracted from Supra mainnet ABI for `0x35be72e2c5b6b2bb8661127fb5bb242d65f3dc83f2c750adb750fd8cb6dfd4a8::cash_stake_wrapper`.
/// Signatures only; all function bodies abort.
module atmos_aggregator::cash_stake_wrapper {

    public entry fun deposit<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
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
