/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::utilsv1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::utilsv1 {

    public entry fun burn_many_nfts<T0>(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun claim_many_streaks<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: bool
    ) {
        abort 0
    }

    public fun format_scaled_percentage(
        arg0: u64
    ): supra_framework::string::String {
        abort 0
    }

    public fun format_scaled_percentage_3dp(
        arg0: u64
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_many_claimable_yield<T0>(
        arg0: vector<address>
    ): u64 {
        abort 0
    }

    public entry fun unstake_all_many_nfts<T0>(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun withdraw_all_many_nfts<T0>(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }
}
