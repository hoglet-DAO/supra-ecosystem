/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::repo`.
/// Signatures only (not original source); all function bodies abort.
module leoex::repo {

    struct BoughtBack has drop, store {
        id: u64,
        taker: address,
        buyback: u64,
        taker_got: u64,
        collateral_back: u64,
    }

    struct CardView has copy, drop {
        id: u64,
        cash_token: address,
        coll_token: address,
        partial: bool,
        cash: u64,
        pool_cash: u64,
        pool_buyback: u64,
        pool_coll: u64,
        duration: u64,
        deadline: u64,
        listing_end: u64,
        min_fill_bps: u64,
        max_per_taker: supra_framework::option::Option<u64>,
        min_coll_bps: u64,
        fee_bps: u64,
        version: u64,
    }

    struct CollateralAdded has drop, store {
        id: u64,
        taker: address,
        amount: u64,
        collateral: u64,
    }

    struct Counter has key {
        id: u64,
        escrow: leoex::core::Escrow,
        deal_id: u64,
        taker: address,
        buyback: u64,
        locked: u64,
        created_at: u64,
        expires_at: u64,
        status: u8,
    }

    struct CounterAccepted has drop, store {
        id: u64,
        deal_id: u64,
        taker: address,
        cash: u64,
        buyback: u64,
    }

    struct CounterClosed has drop, store {
        id: u64,
        deal_id: u64,
        status: u8,
        refund: u64,
    }

    struct CounterConverted has drop, store {
        id: u64,
        deal_id: u64,
        taker: address,
        cash: u64,
        buyback: u64,
    }

    struct CounterCreated has drop, store {
        id: u64,
        deal_id: u64,
        taker: address,
        buyback: u64,
        locked: u64,
        expires_at: u64,
    }

    struct CounterView has copy, drop {
        id: u64,
        addr: address,
        deal_id: u64,
        taker: address,
        buyback: u64,
        locked: u64,
        created_at: u64,
        expires_at: u64,
        status: u8,
    }

    struct Deal has key {
        id: u64,
        escrow: leoex::core::Escrow,
        maker: address,
        cash_token: address,
        coll_token: address,
        partial: bool,
        min_fill_bps: u64,
        max_per_taker: supra_framework::option::Option<u64>,
        cash: u64,
        buyback: u64,
        pool_cash: u64,
        pool_buyback: u64,
        pool_coll: u64,
        duration: u64,
        deadline: u64,
        listing_end: u64,
        private: supra_framework::option::Option<leoex::core::PrivateList>,
        parts: supra_framework::table::Table<address, leoex::repo::Part>,
        part_index: supra_framework::table::Table<u64, address>,
        n_parts: u64,
        open_parts: u64,
        active_counter: supra_framework::table::Table<address, u64>,
        coll_bps_at_create: u64,
        min_coll_bps: u64,
        claim_line_bps: u64,
        deadline_share_bps: u64,
        stale_fallback_secs: u64,
        fee_bps: u64,
        created_at: u64,
        version: u64,
        status: u8,
    }

    struct DealCreated has drop, store {
        id: u64,
        maker: address,
        cash_token: address,
        coll_token: address,
        partial: bool,
        cash: u64,
        buyback: u64,
        collateral: u64,
        duration: u64,
        deadline: u64,
        listing_end: u64,
        coll_bps: u64,
        is_private: bool,
    }

    struct DealEdited has drop, store {
        id: u64,
        buyback: u64,
        version: u64,
    }

    struct DealFilled has drop, store {
        id: u64,
        taker: address,
        cash: u64,
        buyback: u64,
        collateral: u64,
        maker_got: u64,
        deadline: u64,
        pool_cash: u64,
        via_counter: u64,
    }

    struct DealRulesEdited has drop, store {
        id: u64,
        min_fill_bps: u64,
        max_per_taker: supra_framework::option::Option<u64>,
        version: u64,
    }

    struct DealView has copy, drop {
        id: u64,
        addr: address,
        maker: address,
        cash_token: address,
        coll_token: address,
        partial: bool,
        min_fill_bps: u64,
        max_per_taker: supra_framework::option::Option<u64>,
        cash: u64,
        buyback: u64,
        pool_cash: u64,
        pool_buyback: u64,
        pool_coll: u64,
        duration: u64,
        deadline: u64,
        listing_end: u64,
        private_addrs: vector<address>,
        private_shares: vector<u64>,
        n_parts: u64,
        open_parts: u64,
        coll_bps_at_create: u64,
        min_coll_bps: u64,
        claim_line_bps: u64,
        deadline_share_bps: u64,
        stale_fallback_secs: u64,
        fee_bps: u64,
        created_at: u64,
        version: u64,
        status: u8,
    }

    struct ListingExtended has drop, store {
        id: u64,
        listing_end: u64,
        fee: u64,
    }

    struct Part has copy, drop, store {
        taker: address,
        cash: u64,
        buyback: u64,
        collateral: u64,
        status: u8,
    }

    struct PartClaimed has drop, store {
        id: u64,
        taker: address,
        kind: u8,
        taker_coll: u64,
        taker_got: u64,
        maker_back: u64,
    }

    struct PositionView has copy, drop {
        deal_id: u64,
        deal_status: u8,
        deadline: u64,
        part: leoex::repo::Part,
    }

    struct PrivateInvites has drop, store {
        id: u64,
        addrs: vector<address>,
        shares: vector<u64>,
    }

    struct RepoStore has key {
        next_deal_id: u64,
        next_counter_id: u64,
        deals: supra_framework::table::Table<u64, address>,
        counters: supra_framework::table::Table<u64, address>,
        active: leoex::core::IndexList,
        by_maker: supra_framework::table::Table<address, leoex::core::IndexList>,
        by_taker: supra_framework::table::Table<address, leoex::core::IndexList>,
        counters_by_deal: supra_framework::table::Table<u64, leoex::core::IndexList>,
        counters_by_taker: supra_framework::table::Table<address, leoex::core::IndexList>,
    }

    struct UnfilledReturned has drop, store {
        id: u64,
        collateral: u64,
        cash: u64,
    }

    public entry fun accept(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun accept_counter(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun add_collateral(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun buy_back(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun buy_back_all(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun cancel_unfilled(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_counter(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_deadline(
        arg0: &signer,
        arg1: u64,
        arg2: address
    ) {
        abort 0
    }

    public entry fun claim_early(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun convert_counter(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create_counter(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun create_deal(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: u64,
        arg8: u64,
        arg9: bool,
        arg10: u64,
        arg11: vector<address>,
        arg12: vector<u64>
    ) {
        abort 0
    }

    public fun deadline_split(
        arg0: address,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u256
    ): u64 {
        abort 0
    }

    public fun deal_view_addr(
        arg0: &leoex::repo::DealView
    ): address {
        abort 0
    }

    public fun deal_view_deadline(
        arg0: &leoex::repo::DealView
    ): u64 {
        abort 0
    }

    public fun deal_view_listing_end(
        arg0: &leoex::repo::DealView
    ): u64 {
        abort 0
    }

    public fun deal_view_pool(
        arg0: &leoex::repo::DealView
    ): (u64, u64, u64) {
        abort 0
    }

    public fun deal_view_status(
        arg0: &leoex::repo::DealView
    ): u8 {
        abort 0
    }

    public fun deal_view_version(
        arg0: &leoex::repo::DealView
    ): u64 {
        abort 0
    }

    public entry fun edit_buyback(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun edit_fill_rules(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: bool,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun extend_listing(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_active(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::repo::DealView>) {
        abort 0
    }

    #[view]
    public fun get_active_cards(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (u64, u64, vector<leoex::repo::CardView>) {
        abort 0
    }

    #[view]
    public fun get_claimables(
        arg0: address
    ): (vector<u64>, vector<u64>, vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_collateral_bps(
        arg0: u64,
        arg1: address
    ): (u64, bool) {
        abort 0
    }

    #[view]
    public fun get_counter(
        arg0: u64
    ): leoex::repo::CounterView {
        abort 0
    }

    #[view]
    public fun get_counters_by_deal(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::repo::CounterView>) {
        abort 0
    }

    #[view]
    public fun get_counters_by_taker(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::repo::CounterView>) {
        abort 0
    }

    #[view]
    public fun get_deal(
        arg0: u64
    ): leoex::repo::DealView {
        abort 0
    }

    #[view]
    public fun get_deals_by_maker(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::repo::DealView>) {
        abort 0
    }

    #[view]
    public fun get_deals_by_taker(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::repo::DealView>) {
        abort 0
    }

    #[view]
    public fun get_invited(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::repo::DealView>) {
        abort 0
    }

    #[view]
    public fun get_part(
        arg0: u64,
        arg1: address
    ): leoex::repo::Part {
        abort 0
    }

    #[view]
    public fun get_parts(
        arg0: u64
    ): vector<leoex::repo::Part> {
        abort 0
    }

    #[view]
    public fun get_positions(
        arg0: address
    ): vector<leoex::repo::PositionView> {
        abort 0
    }

    #[view]
    public fun get_stale_counters_by_deal(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64, vector<leoex::repo::CounterView>) {
        abort 0
    }

    public fun min_apr_bps(
        arg0: u64
    ): u64 {
        abort 0
    }

    public fun part_flows(
        arg0: &leoex::repo::Part
    ): (u64, u64, u64, u8) {
        abort 0
    }

    public entry fun post_message(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun reject_counter(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun withdraw_counter(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
