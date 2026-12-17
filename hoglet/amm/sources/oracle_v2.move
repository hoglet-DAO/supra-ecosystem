/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::amm_oracle_v2`.
/// Signatures only; all function bodies abort. Not original upstream source.
module spike_amm::amm_oracle_v2 {

    struct Observation has copy, drop, store {
        timestamp: u64,
        price_0_cumulative: u128,
        price_1_cumulative: u128,
    }

    struct ObservationWindow has copy, drop, store {
        prev: spike_amm::amm_oracle_v2::Observation,
        curr: spike_amm::amm_oracle_v2::Observation,
    }

    struct OracleV2 has key {
        anchor_token: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        windows: supra_framework::smart_table::SmartTable<supra_framework::object::Object<spike_amm::amm_pair::Pair>, spike_amm::amm_oracle_v2::ObservationWindow>,
        router_tokens: supra_framework::smart_vector::SmartVector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
    }

    struct RouterTokenEvent has drop, store {
        token: address,
        is_added: bool,
    }

    struct UpdateEvent has drop, store {
        pair: address,
        price_0_cumulative: u128,
        price_1_cumulative: u128,
        timestamp: u64,
    }

    public entry fun add_router_token(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun consult_router_fallback(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u128) {
        abort 0
    }

    #[view]
    public fun consult_v2(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u128) {
        abort 0
    }

    #[view]
    public fun get_anchor_token(): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun get_average_price_v2(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u128) {
        abort 0
    }

    #[view]
    public fun get_router_token(arg0: u64): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun get_router_token_length(): (u64) {
        abort 0
    }

    public entry fun initialize_v2(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    #[view]
    public fun is_initialized(): (bool) {
        abort 0
    }

    public entry fun remove_router_token(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    public fun update(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (bool) {
        abort 0
    }

}
