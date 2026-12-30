/// Interface derived from the project mainnet source for `hoglet_intents::risk_oracle`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::risk_oracle {

    struct RiskOracle has key {
        anchor_token: address,
        supra_usdt_pair_id: u32,
        supra_usdt_pair_set: bool,
        max_staleness_secs: u64,
        max_deviation_bps: u64,
        min_twap_reserve: u64,
        require_two_sources: bool,
        use_twap_fallback: bool,
        token_pair_ids: supra_framework::table::Table<address, u32>,
        token_pair_in_supra: supra_framework::table::Table<address, bool>,
    }

    struct OracleConfigUpdated has drop, store {
        anchor_token: address,
        max_staleness_secs: u64,
        max_deviation_bps: u64,
        min_twap_reserve: u64,
        require_two_sources: bool,
        use_twap_fallback: bool,
    }

    struct TokenPairUpdated has drop, store {
        token: address, pair_id: u32, in_supra: bool,
    }

    struct SupraUsdtPairUpdated has drop, store {
        pair_id: u32, is_set: bool,
    }

    public entry fun set_anchor_token(admin: &signer, token: address) {
        abort 0
    }

    public entry fun set_token_pair_id(admin: &signer, token: address, pair_id: u32) {
        abort 0
    }

    public entry fun set_token_pair_in_supra(admin: &signer, token: address, pair_id: u32) {
        abort 0
    }

    public entry fun set_supra_usdt_pair_id(admin: &signer, pair_id: u32) {
        abort 0
    }

    public entry fun set_price_params(admin: &signer, max_staleness_secs: u64, max_deviation_bps: u64, min_twap_reserve: u64, require_two_sources: bool, use_twap_fallback: bool) {
        abort 0
    }

    #[view]
    public fun anchor_token(): address {
        abort 0
    }

    #[view]
    public fun token_pair_id(token: address): u32 {
        abort 0
    }

    #[view]
    public fun token_pair_in_supra(token: address): bool {
        abort 0
    }

    #[view]
    public fun supra_usdt_pair_id(): u32 {
        abort 0
    }

    #[view]
    public fun price_config(): (address, u32, bool, u64, u64, u64, bool, bool) {
        abort 0
    }

    #[view]
    public fun price_params(): (u64, u64, u64, bool, bool) {
        abort 0
    }

    public fun price_1e8(token: address): (u256, u8) {
        abort 0
    }

    public fun value_1e8(token: address, amount: u64): u256 {
        abort 0
    }

    #[view]
    public fun price_of(token: address): (u256, u8) {
        abort 0
    }

    #[view]
    public fun source_status(token: address): (u256, bool, u256, bool) {
        abort 0
    }

}
