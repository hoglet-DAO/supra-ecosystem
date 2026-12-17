/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::otc`.
/// Signatures only; all function bodies abort.
module dex::otc {

    struct Closed has drop, store {
        id: u64,
        maker: address,
        status: u8,
        refund: u64,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        treasury: address,
        maker_bps: u64,
        taker_bps: u64,
        post_fee: u64,
        feature_fee: u64,
        guard_pk: vector<u8>,
        paused: bool,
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
        give_out: u64,
        pay: u64,
        maker_got: u64,
        taker_fee: u64,
        maker_fee: u64,
        fee_asset: address,
        left: u64,
        time: u64,
    }

    struct Offer has key {
        id: u64,
        maker: address,
        give: address,
        want: address,
        amount: u64,
        want_total: u64,
        left: u64,
        want_left: u64,
        reserve: u64,
        min_fill: u64,
        aon: bool,
        taker: address,
        band_bps: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        filled: u64,
        got: u64,
        fees: u64,
        fills: u64,
        maker_bps: u64,
        taker_bps: u64,
        featured_until: u64,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct OfferView has copy, drop, store {
        id: u64,
        maker: address,
        give: address,
        want: address,
        amount: u64,
        want_total: u64,
        left: u64,
        want_left: u64,
        reserve: u64,
        min_fill: u64,
        aon: bool,
        taker: address,
        band_bps: u64,
        expires: u64,
        created: u64,
        ended: u64,
        status: u8,
        filled: u64,
        got: u64,
        fees: u64,
        fills: u64,
        maker_bps: u64,
        taker_bps: u64,
        featured_until: u64,
    }

    struct Posted has drop, store {
        id: u64,
        maker: address,
        give: address,
        want: address,
        amount: u64,
        want_total: u64,
        min_fill: u64,
        aon: bool,
        taker: address,
        band_bps: u64,
        expires: u64,
        maker_bps: u64,
        taker_bps: u64,
        post_fee: u64,
        time: u64,
    }

    struct PriceChanged has drop, store {
        id: u64,
        maker: address,
        want_left: u64,
        left: u64,
        time: u64,
    }

    struct SettingsChanged has drop, store {
        operator: address,
        treasury: address,
        maker_bps: u64,
        taker_bps: u64,
        post_fee: u64,
        feature_fee: u64,
        guard_pk: vector<u8>,
        paused: bool,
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

    public entry fun feature(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun features(): u64 {
        abort 0
    }

    public entry fun fill(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun fill_v2(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun guard_message(
        arg0: u64,
        arg1: address,
        arg2: u64,
        arg3: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun offer(
        arg0: u64
    ): dex::otc::OfferView {
        abort 0
    }

    #[view]
    public fun offers(
        arg0: vector<u64>
    ): vector<dex::otc::OfferView> {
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
    ): vector<dex::otc::OfferView> {
        abort 0
    }

    public entry fun post(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: address,
        arg8: u64,
        arg9: u64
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
        arg0: u64,
        arg1: u64
    ): (u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun set_fees(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun set_guard_key(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_price(
        arg0: &signer,
        arg1: u64,
        arg2: u64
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
    public fun settings(): (address, address, address, u64, u64, u64, u64, vector<u8>, bool, u64, u64) {
        abort 0
    }
}
