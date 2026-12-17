/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::bundle`.
/// Signatures only; all function bodies abort.
module dex::bundle {

    struct Closed has drop, store {
        id: u64,
        maker: address,
        status: u8,
        held: bool,
        owed: u64,
        time: u64,
    }

    struct Config has key {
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
        taker_nfts: vector<address>,
        taker_v1: dex::bundle::V1s,
        owed: u64,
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
        give_v1: dex::bundle::V1s,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_v1: dex::bundle::V1s,
        want_v1c: dex::bundle::V1Colls,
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
        owed: dex::bundle::V1s,
        vault: address,
        vault_cap: supra_framework::option::Option<supra_framework::account::SignerCapability>,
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
        give_v1: dex::bundle::V1s,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_v1: dex::bundle::V1s,
        want_v1c: dex::bundle::V1Colls,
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
        owed: dex::bundle::V1s,
        vault: address,
    }

    struct PausedChanged has drop, store {
        paused: bool,
        time: u64,
    }

    struct Posted has drop, store {
        id: u64,
        addr: address,
        maker: address,
        taker: address,
        reply_to: u64,
        give_nfts: vector<address>,
        give_v1: dex::bundle::V1s,
        give_assets: vector<address>,
        give_amounts: vector<u64>,
        want_nfts: vector<address>,
        want_colls: vector<address>,
        want_v1: dex::bundle::V1s,
        want_v1c: dex::bundle::V1Colls,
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
        owed: u64,
        time: u64,
    }

    struct V1Colls has copy, drop, store {
        creators: vector<address>,
        colls: vector<supra_framework::string::String>,
    }

    struct V1s has copy, drop, store {
        creators: vector<address>,
        colls: vector<supra_framework::string::String>,
        names: vector<supra_framework::string::String>,
        pvs: vector<u64>,
    }

    public entry fun cancel(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_v1(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64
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
        arg2: vector<address>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ) {
        abort 0
    }

    #[view]
    public fun fillable(
        arg0: u64
    ): u8 {
        abort 0
    }

    public entry fun init(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun offer(
        arg0: u64
    ): dex::bundle::OfferView {
        abort 0
    }

    #[view]
    public fun offers(
        arg0: vector<u64>
    ): vector<dex::bundle::OfferView> {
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
    ): vector<dex::bundle::OfferView> {
        abort 0
    }

    public entry fun post(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<supra_framework::string::String>,
        arg5: vector<u64>,
        arg6: vector<address>,
        arg7: vector<u64>,
        arg8: vector<address>,
        arg9: vector<address>,
        arg10: vector<address>,
        arg11: vector<supra_framework::string::String>,
        arg12: vector<supra_framework::string::String>,
        arg13: vector<u64>,
        arg14: vector<address>,
        arg15: vector<supra_framework::string::String>,
        arg16: vector<address>,
        arg17: vector<u64>,
        arg18: u64,
        arg19: address,
        arg20: u64,
        arg21: u64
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

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (bool, u64, u64) {
        abort 0
    }

    public fun view_addr(
        arg0: &dex::bundle::OfferView
    ): address {
        abort 0
    }

    public fun view_held(
        arg0: &dex::bundle::OfferView
    ): bool {
        abort 0
    }

    public fun view_left(
        arg0: &dex::bundle::OfferView
    ): u64 {
        abort 0
    }

    public fun view_owed(
        arg0: &dex::bundle::OfferView
    ): u64 {
        abort 0
    }

    public fun view_post_paid(
        arg0: &dex::bundle::OfferView
    ): u64 {
        abort 0
    }

    public fun view_status(
        arg0: &dex::bundle::OfferView
    ): u8 {
        abort 0
    }

    public fun view_vault(
        arg0: &dex::bundle::OfferView
    ): address {
        abort 0
    }
}
