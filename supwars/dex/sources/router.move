/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::router`.
/// Signatures only; all function bodies abort.
module dex::router {

    struct RouteSwap has drop, store {
        who: address,
        asset_in: address,
        asset_out: address,
        amount_in: u64,
        amount_out: u64,
        hops: u64,
        paths: u64,
    }

    struct SiteFeePaid has drop, store {
        who: address,
        to: address,
        asset: address,
        amount: u64,
        bps: u64,
    }

    struct ZapIn has drop, store {
        who: address,
        pool: address,
        asset_in: address,
        amount_in: u64,
        swapped: u64,
        got: u64,
        lp: u64,
        back_in: u64,
        back_other: u64,
    }

    #[view]
    public fun best_path(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (vector<address>, vector<address>, u64) {
        abort 0
    }

    #[view]
    public fun best_path_exact_out(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (vector<address>, vector<address>, u64) {
        abort 0
    }

    public(friend) fun check_zap_impact(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun max_hops(): u64 {
        abort 0
    }

    #[view]
    public fun max_site_fee_bps(): u64 {
        abort 0
    }

    public(friend) fun pay_site_exact(
        arg0: &signer,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun quote_in(
        arg0: vector<address>,
        arg1: u64
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun quote_in_v2(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: u64
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun quote_out(
        arg0: vector<address>,
        arg1: u64
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun quote_out_v2(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: u64
    ): vector<u64> {
        abort 0
    }

    public entry fun swap_exact_in(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_with_fee(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_in_with_fee_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_with_fee(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_exact_out_with_fee_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public fun swap_path(
        arg0: &signer,
        arg1: vector<address>,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun swap_path_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: supra_framework::fungible_asset::FungibleAsset
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun swap_path_with_fee(
        arg0: &signer,
        arg1: vector<address>,
        arg2: supra_framework::fungible_asset::FungibleAsset,
        arg3: address,
        arg4: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public fun swap_path_with_fee_v2(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: supra_framework::fungible_asset::FungibleAsset,
        arg4: address,
        arg5: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public entry fun swap_split_exact_in(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_v2(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<address>>,
        arg3: vector<u64>,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_with_fee(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: u64,
        arg5: address,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun swap_split_exact_in_with_fee_v2(
        arg0: &signer,
        arg1: vector<vector<address>>,
        arg2: vector<vector<address>>,
        arg3: vector<u64>,
        arg4: u64,
        arg5: u64,
        arg6: address,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun zap_in(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun zap_in_v2(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun zap_split(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun zap_split_v2(
        arg0: address,
        arg1: address,
        arg2: address,
        arg3: u64
    ): (u64, u64) {
        abort 0
    }
}
