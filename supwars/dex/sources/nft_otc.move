/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::nft_otc`.
/// Signatures only; all function bodies abort.
module dex::nft_otc {

    struct Closed has drop, store {
        id: u64,
        maker: address,
        status: u8,
        held: bool,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        treasury: address,
        post_fee: u64,
        nft_fee: u64,
        swap_fee: u64,
        maker_bps: u64,
        taker_bps: u64,
        feature_fee: u64,
        paused: bool,
        hook_ok: vector<address>,
        next_id: u64,
        offers: supra_framework::table::Table<u64, address>,
        open: supra_framework::table::Table<u64, u64>,
        open_len: u64,
        pos: supra_framework::table::Table<u64, u64>,
        by_maker: supra_framework::table::Table<address, vector<u64>>,
        open_of: supra_framework::table::Table<address, u64>,
        extra: supra_framework::table::Table<u64, vector<u8>>,
    }

    struct Featured has drop, store {
        id: u64,
        payer: address,
        days: u64,
        paid: u64,
        until: u64,
        time: u64,
    }

    struct Filled has drop, store {
        id: u64,
        maker: address,
        taker: address,
        taker_nfts: vector<address>,
        maker_fees: vector<u64>,
        taker_fees: vector<u64>,
        swap_fees: u64,
        left: u64,
        time: u64,
    }

    struct Offer has key {
        id: u64,
        maker: address,
        taker: address,
        reply_to: u64,
        give_nfts: vector<address>,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_assets: vector<address>,
        want_amounts: vector<u64>,
        copies: u64,
        left: u64,
        reserve: u64,
        post_paid: u64,
        maker_bps: u64,
        taker_bps: u64,
        swap_fee: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        fills: u64,
        featured_until: u64,
        held: bool,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct OfferView has copy, drop, store {
        id: u64,
        addr: address,
        maker: address,
        taker: address,
        reply_to: u64,
        give_nfts: vector<address>,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_assets: vector<address>,
        want_amounts: vector<u64>,
        copies: u64,
        left: u64,
        reserve: u64,
        post_paid: u64,
        maker_bps: u64,
        taker_bps: u64,
        swap_fee: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        fills: u64,
        featured_until: u64,
        held: bool,
    }

    struct Posted has drop, store {
        id: u64,
        maker: address,
        taker: address,
        reply_to: u64,
        give_nfts: vector<address>,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_assets: vector<address>,
        want_amounts: vector<u64>,
        copies: u64,
        expires: u64,
        post_paid: u64,
        reserve: u64,
        maker_bps: u64,
        taker_bps: u64,
        swap_fee: u64,
        time: u64,
    }

    struct Returned has drop, store {
        id: u64,
        maker: address,
        held: bool,
        time: u64,
    }

    struct SettingsChanged has drop, store {
        operator: address,
        pending: address,
        treasury: address,
        post_fee: u64,
        nft_fee: u64,
        swap_fee: u64,
        maker_bps: u64,
        taker_bps: u64,
        feature_fee: u64,
        paused: bool,
        hook_ok: vector<address>,
        time: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun expire(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun expire_many(
        arg0: &signer,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public entry fun feature(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun fill(
        arg0: &signer,
        arg1: u64,
        arg2: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun fillable(
        arg0: u64
    ): u8 {
        abort 0
    }

    #[view]
    public fun hook_ok(): vector<address> {
        abort 0
    }

    #[view]
    public fun offer(
        arg0: u64
    ): dex::nft_otc::OfferView {
        abort 0
    }

    #[view]
    public fun offers(
        arg0: vector<u64>
    ): vector<dex::nft_otc::OfferView> {
        abort 0
    }

    #[view]
    public fun offers_of(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    #[view]
    public fun open_page(
        arg0: u64,
        arg1: u64
    ): vector<dex::nft_otc::OfferView> {
        abort 0
    }

    public entry fun post(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<u64>,
        arg4: vector<address>,
        arg5: vector<address>,
        arg6: vector<address>,
        arg7: vector<u64>,
        arg8: u64,
        arg9: address,
        arg10: u64,
        arg11: u64
    ) {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun quote(
        arg0: u64
    ): (vector<u64>, vector<u64>, u64) {
        abort 0
    }

    public entry fun retry(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_fees(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun set_hook_ok(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (address, address, address, u64, u64, u64, u64, u64, u64, bool, u64, u64) {
        abort 0
    }

    public fun view_addr(
        arg0: &dex::nft_otc::OfferView
    ): address {
        abort 0
    }

    public fun view_held(
        arg0: &dex::nft_otc::OfferView
    ): bool {
        abort 0
    }

    public fun view_left(
        arg0: &dex::nft_otc::OfferView
    ): u64 {
        abort 0
    }

    public fun view_post_paid(
        arg0: &dex::nft_otc::OfferView
    ): u64 {
        abort 0
    }

    public fun view_reserve(
        arg0: &dex::nft_otc::OfferView
    ): u64 {
        abort 0
    }

    public fun view_status(
        arg0: &dex::nft_otc::OfferView
    ): u8 {
        abort 0
    }
}
