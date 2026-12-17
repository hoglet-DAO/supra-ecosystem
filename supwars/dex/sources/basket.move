/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::basket`.
/// Signatures only; all function bodies abort.
module dex::basket {

    struct Basket has key {
        id: u64,
        extend_ref: supra_framework::object::ExtendRef,
        agent: supra_framework::object::ExtendRef,
        mint_ref: supra_framework::fungible_asset::MintRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        coins: vector<address>,
        weights: vector<u64>,
        fixed: vector<bool>,
        pools: vector<vector<address>>,
        kinds: vector<vector<u8>>,
        ref_depth: vector<u64>,
        fee_bps: u64,
        cap: u64,
        buys_paused: bool,
        max_slip_bps: u64,
        max_leg_bps: u64,
        drop_bps: u64,
        delay: u64,
        min_depth: u64,
        max_weight: u64,
        pending: vector<dex::basket::Mix>,
        fees: u64,
        legs: u64,
        stuck: vector<address>,
        extra: u64,
        fixed_w: vector<u64>,
        ref_price: vector<u256>,
        floor_bps: u64,
        approved: vector<address>,
    }

    struct BasketCreated has drop, store {
        id: u64,
        addr: address,
        time: u64,
    }

    struct BasketSettings has drop, store {
        id: u64,
        fee_bps: u64,
        cap: u64,
        buys_paused: bool,
        max_slip_bps: u64,
        max_leg_bps: u64,
        drop_bps: u64,
        delay: u64,
        min_depth: u64,
        max_weight: u64,
        time: u64,
    }

    struct BasketView has copy, drop {
        id: u64,
        addr: address,
        coins: vector<address>,
        weights: vector<u64>,
        fixed: vector<bool>,
        pools: vector<vector<address>>,
        kinds: vector<vector<u8>>,
        balances: vector<u64>,
        values: vector<u64>,
        depths: vector<u64>,
        ref_depth: vector<u64>,
        supply: u64,
        value: u64,
        fee_bps: u64,
        cap: u64,
        buys_paused: bool,
        max_slip_bps: u64,
        max_leg_bps: u64,
        drop_bps: u64,
        delay: u64,
        min_depth: u64,
        max_weight: u64,
        pending: vector<dex::basket::Mix>,
        fees: u64,
        legs: u64,
        stuck: vector<address>,
        extra: u64,
        fixed_w: vector<u64>,
        ref_price: vector<u256>,
        floor_bps: u64,
        approved: vector<address>,
    }

    struct Bought has drop, store {
        id: u64,
        buyer: address,
        supra: u64,
        fee: u64,
        shares: u64,
        with_coins: bool,
        time: u64,
    }

    struct CoinDropped has drop, store {
        id: u64,
        by: address,
        coin: address,
        depth: u64,
        ref_depth: u64,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        curator: address,
        keepers: vector<address>,
        treasury: address,
        next_id: u64,
        baskets: supra_framework::table::Table<u64, address>,
        ids: vector<u64>,
    }

    struct Mix has copy, drop, store {
        coins: vector<address>,
        weights: vector<u64>,
        fixed: vector<bool>,
        pools: vector<vector<address>>,
        kinds: vector<vector<u8>>,
        at: u64,
        by: address,
        by_op: bool,
        depth: vector<u64>,
        price: vector<u256>,
        held: vector<address>,
    }

    struct MixApplied has drop, store {
        id: u64,
        coins: vector<address>,
        weights: vector<u64>,
        time: u64,
    }

    struct MixCancelled has drop, store {
        id: u64,
        by: address,
        time: u64,
    }

    struct MixProposed has drop, store {
        id: u64,
        by: address,
        coins: vector<address>,
        weights: vector<u64>,
        at: u64,
        time: u64,
    }

    struct Rebalanced has drop, store {
        id: u64,
        keeper: address,
        coin: address,
        sell: bool,
        amount_in: u64,
        amount_out: u64,
        time: u64,
    }

    struct RolesChanged has drop, store {
        operator: address,
        pending: address,
        curator: address,
        keepers: vector<address>,
        treasury: address,
        time: u64,
    }

    struct Sold has drop, store {
        id: u64,
        seller: address,
        shares: u64,
        supra_out: u64,
        to_supra: bool,
        time: u64,
    }

    struct SoldOut has drop, store {
        id: u64,
        coin: address,
        amount_in: u64,
        amount_out: u64,
        time: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun apply_mix(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun basket(
        arg0: u64
    ): dex::basket::BasketView {
        abort 0
    }

    #[view]
    public fun baskets(): vector<u64> {
        abort 0
    }

    public entry fun buy(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: vector<vector<address>>,
        arg5: vector<vector<u8>>,
        arg6: vector<vector<u64>>
    ) {
        abort 0
    }

    public entry fun buy_with_coins(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u64>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun cancel_mix(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun create_basket(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<address>,
        arg6: vector<u64>,
        arg7: vector<bool>,
        arg8: vector<vector<address>>,
        arg9: vector<vector<u8>>,
        arg10: u64
    ) {
        abort 0
    }

    public entry fun drop_coin(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun limits(): (u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun mint_quote(
        arg0: u64,
        arg1: vector<u64>,
        arg2: u64
    ): u64 {
        abort 0
    }

    public entry fun offer_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun propose_mix(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>,
        arg3: vector<u64>,
        arg4: vector<bool>,
        arg5: vector<vector<address>>,
        arg6: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun rebalance(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: bool,
        arg4: u64,
        arg5: vector<address>,
        arg6: vector<u8>,
        arg7: vector<u64>,
        arg8: u64
    ) {
        abort 0
    }

    #[view]
    public fun roles(): (address, address, address, vector<address>, address) {
        abort 0
    }

    public entry fun sell(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public entry fun sell_out(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: vector<address>,
        arg5: vector<u8>,
        arg6: vector<u64>,
        arg7: u64
    ) {
        abort 0
    }

    #[view]
    public fun sell_quote(
        arg0: u64,
        arg1: u64
    ): vector<u64> {
        abort 0
    }

    public entry fun sell_to_supra(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: vector<vector<address>>,
        arg5: vector<vector<u8>>,
        arg6: vector<vector<u64>>
    ) {
        abort 0
    }

    public entry fun set_approved_pools(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_buys_paused(
        arg0: &signer,
        arg1: u64,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_roles(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: address
    ) {
        abort 0
    }

    public entry fun set_sell_floor(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_settings(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64,
        arg9: u64
    ) {
        abort 0
    }

    public entry fun set_stuck(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun unlist_dust(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }
}
