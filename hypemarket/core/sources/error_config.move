/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::error_config`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::error_config {

    public fun get_ebelow_minimum_return(): u64 {
        abort 0
    }

    public fun get_ecollateral_token_not_allowed(): u64 {
        abort 0
    }

    public fun get_ecost_exceeds_max_cost_allowed(): u64 {
        abort 0
    }

    public fun get_efees_exceeds_maximum(): u64 {
        abort 0
    }

    public fun get_einsufficient_shares(): u64 {
        abort 0
    }

    public fun get_einvalid_amount(): u64 {
        abort 0
    }

    public fun get_einvalid_collateral_token_config(): u64 {
        abort 0
    }

    public fun get_einvalid_outcome(): u64 {
        abort 0
    }

    public fun get_einvalid_param(): u64 {
        abort 0
    }

    public fun get_einvalid_precision_factor(): u64 {
        abort 0
    }

    public fun get_einvalid_state(): u64 {
        abort 0
    }

    public fun get_emarket_already_registered(): u64 {
        abort 0
    }

    public fun get_emarket_not_registered(): u64 {
        abort 0
    }

    public fun get_eno_tokens_to_redeem(): u64 {
        abort 0
    }

    public fun get_enot_acl_owner(): u64 {
        abort 0
    }

    public fun get_enot_hypemarket_account(): u64 {
        abort 0
    }

    public fun get_enot_market_config_manager_admin(): u64 {
        abort 0
    }

    public fun get_enot_pending(): u64 {
        abort 0
    }

    public fun get_enot_resolved(): u64 {
        abort 0
    }

    public fun get_epaused(): u64 {
        abort 0
    }

    public fun get_eredeem_zero(): u64 {
        abort 0
    }

    public fun get_erole_mismatch(): u64 {
        abort 0
    }

    public fun get_eroles_not_initialized(): u64 {
        abort 0
    }

    public fun get_eunauthorized(): u64 {
        abort 0
    }

    public fun get_eunauthorized_resolver(): u64 {
        abort 0
    }

    public fun get_ezero_address_not_valid(): u64 {
        abort 0
    }

    public fun get_ezero_recipient(): u64 {
        abort 0
    }
}
