/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::otc`.
/// Signatures only (not original source); all function bodies abort.
module leoex::otc {

    struct CardView has copy, drop {
        id: u64,
        sell_token: address,
        buy_token: address,
        total: u64,
        remaining: u64,
        price_sell: u64,
        price_buy: u64,
        min_fill_bps: u64,
        all_or_nothing: bool,
        max_per_taker: supra_framework::option::Option<u64>,
        expires_at: u64,
        fee_bps: u64,
        version: u64,
    }

    struct Counter has key {
        id: u64,
        escrow: leoex::core::Escrow,
        offer_id: u64,
        taker: address,
        amount: u64,
        locked: u64,
        created_at: u64,
        expires_at: u64,
        status: u8,
    }

    struct CounterAccepted has drop, store {
        id: u64,
        offer_id: u64,
        taker: address,
        x: u64,
        y: u64,
        pay: u64,
        refund: u64,
    }

    struct CounterClosed has drop, store {
        id: u64,
        offer_id: u64,
        status: u8,
        refund: u64,
    }

    struct CounterConverted has drop, store {
        id: u64,
        offer_id: u64,
        taker: address,
        x: u64,
        y: u64,
        pay: u64,
        refund: u64,
    }

    struct CounterCreated has drop, store {
        id: u64,
        offer_id: u64,
        taker: address,
        amount: u64,
        locked: u64,
        expires_at: u64,
    }

    struct CounterView has copy, drop {
        id: u64,
        addr: address,
        offer_id: u64,
        taker: address,
        amount: u64,
        locked: u64,
        created_at: u64,
        expires_at: u64,
        status: u8,
    }

    struct Offer has key {
        id: u64,
        escrow: leoex::core::Escrow,
        maker: address,
        sell_token: address,
        buy_token: address,
        total: u64,
        remaining: u64,
        price_sell: u64,
        price_buy: u64,
        min_fill_bps: u64,
        all_or_nothing: bool,
        max_per_taker: supra_framework::option::Option<u64>,
        private: supra_framework::option::Option<leoex::core::PrivateList>,
        bought: supra_framework::table::Table<address, u64>,
        active_counter: supra_framework::table::Table<address, u64>,
        created_at: u64,
        expires_at: u64,
        version: u64,
        fee_bps: u64,
        status: u8,
    }

    struct OfferClosed has drop, store {
        id: u64,
        status: u8,
        returned: u64,
    }

    struct OfferCreated has drop, store {
        id: u64,
        maker: address,
        sell_token: address,
        buy_token: address,
        total: u64,
        price_sell: u64,
        price_buy: u64,
        min_fill_bps: u64,
        all_or_nothing: bool,
        max_per_taker: supra_framework::option::Option<u64>,
        is_private: bool,
        expires_at: u64,
    }

    struct OfferEdited has drop, store {
        id: u64,
        price_sell: u64,
        price_buy: u64,
        min_fill_bps: u64,
        all_or_nothing: bool,
        max_per_taker: supra_framework::option::Option<u64>,
        version: u64,
    }

    struct OfferExtended has drop, store {
        id: u64,
        expires_at: u64,
        fee: u64,
    }

    struct OfferFilled has drop, store {
        id: u64,
        taker: address,
        fill: u64,
        pay: u64,
        maker_got: u64,
        taker_got: u64,
        remaining: u64,
        via_counter: u64,
    }

    struct OfferView has copy, drop {
        id: u64,
        addr: address,
        maker: address,
        sell_token: address,
        buy_token: address,
        total: u64,
        remaining: u64,
        price_sell: u64,
        price_buy: u64,
        min_fill_bps: u64,
        all_or_nothing: bool,
        max_per_taker: supra_framework::option::Option<u64>,
        private_addrs: vector<address>,
        private_shares: vector<u64>,
        created_at: u64,
        expires_at: u64,
        version: u64,
        fee_bps: u64,
        status: u8,
    }

    struct OtcStore has key {
        next_offer_id: u64,
        next_counter_id: u64,
        offers: supra_framework::table::Table<u64, address>,
        counters: supra_framework::table::Table<u64, address>,
        active: leoex::core::IndexList,
        by_pair: supra_framework::table::Table<leoex::otc::PairKey, leoex::core::IndexList>,
        by_maker: supra_framework::table::Table<address, leoex::core::IndexList>,
        counters_by_offer: supra_framework::table::Table<u64, leoex::core::IndexList>,
        counters_by_taker: supra_framework::table::Table<address, leoex::core::IndexList>,
    }

    struct PairKey has copy, drop, store {
        sell: address,
        buy: address,
    }

    struct PrivateInvites has drop, store {
        id: u64,
        addrs: vector<address>,
        shares: vector<u64>,
    }

    public entry fun accept_counter(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun cancel(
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

    public entry fun claim_expired(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun convert_counter_to_fill(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public fun counter_view_addr(
        arg0: &leoex::otc::CounterView
    ): address {
        abort 0
    }

    public fun counter_view_expires(
        arg0: &leoex::otc::CounterView
    ): u64 {
        abort 0
    }

    public fun counter_view_status(
        arg0: &leoex::otc::CounterView
    ): u8 {
        abort 0
    }

    public entry fun create_counter<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_offer<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: bool,
        arg8: bool,
        arg9: u64,
        arg10: vector<address>,
        arg11: vector<u64>
    ) {
        abort 0
    }

    public entry fun edit_offer(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: bool,
        arg6: bool,
        arg7: u64
    ) {
        abort 0
    }

    public entry fun extend(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun fill<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_active(
        arg0: u64,
        arg1: u64
    ): (u64, vector<leoex::otc::OfferView>) {
        abort 0
    }

    #[view]
    public fun get_active_by_pair(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: u64
    ): (u64, vector<leoex::otc::OfferView>) {
        abort 0
    }

    #[view]
    public fun get_active_cards(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (u64, u64, vector<leoex::otc::CardView>) {
        abort 0
    }

    #[view]
    public fun get_bought(
        arg0: u64,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_claimables(
        arg0: address
    ): (vector<u64>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_counter(
        arg0: u64
    ): leoex::otc::CounterView {
        abort 0
    }

    #[view]
    public fun get_counters_by_offer(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::otc::CounterView>) {
        abort 0
    }

    #[view]
    public fun get_counters_by_taker(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::otc::CounterView>) {
        abort 0
    }

    #[view]
    public fun get_invited(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::otc::OfferView>) {
        abort 0
    }

    #[view]
    public fun get_offer(
        arg0: u64
    ): leoex::otc::OfferView {
        abort 0
    }

    #[view]
    public fun get_offers_by_maker(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (u64, vector<leoex::otc::OfferView>) {
        abort 0
    }

    #[view]
    public fun get_stale_counters(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64, vector<leoex::otc::CounterView>) {
        abort 0
    }

    public fun offer_view_addr(
        arg0: &leoex::otc::OfferView
    ): address {
        abort 0
    }

    public fun offer_view_expires(
        arg0: &leoex::otc::OfferView
    ): u64 {
        abort 0
    }

    public fun offer_view_remaining(
        arg0: &leoex::otc::OfferView
    ): u64 {
        abort 0
    }

    public fun offer_view_status(
        arg0: &leoex::otc::OfferView
    ): u8 {
        abort 0
    }

    public fun offer_view_version(
        arg0: &leoex::otc::OfferView
    ): u64 {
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
