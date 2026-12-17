/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::lslmsr_dynamic`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::lslmsr_dynamic {

    public fun calculate_prices(
        arg0: &vector<u64>,
        arg1: u64,
        arg2: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): vector<u64> {
        abort 0
    }

    public fun calculate_purchase_cost(
        arg0: &vector<u64>,
        arg1: &vector<u8>,
        arg2: &vector<u64>,
        arg3: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u128 {
        abort 0
    }

    public fun calculate_sale_return(
        arg0: &vector<u64>,
        arg1: &vector<u8>,
        arg2: &vector<u64>,
        arg3: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u128 {
        abort 0
    }

    public fun calculate_shares_for_collateral(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig,
        arg1: &vector<u64>,
        arg2: u8,
        arg3: u64
    ): u64 {
        abort 0
    }

    public fun get_alpha_bps(
        arg0: &vector<u64>,
        arg1: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u128 {
        abort 0
    }

    public fun get_lsmsr_cost(
        arg0: &vector<u64>,
        arg1: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u128 {
        abort 0
    }

    public fun get_power_law_params_for_fixed_alpha(
        arg0: u64
    ): hypemarket_core::alpha_curve_config::AlphaCurveConfig {
        abort 0
    }
}
