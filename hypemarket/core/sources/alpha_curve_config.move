/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::alpha_curve_config`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::alpha_curve_config {

    struct AlphaCurveConfig has copy, drop, store {
        T0: u64,
        alpha0_bps: u64,
        T1: u64,
        alpha1_bps: u64,
        T2: u64,
        alpha2_bps: u64,
        c1_fp: u64,
        c2_fp: u64,
    }

    public fun create(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64
    ): hypemarket_core::alpha_curve_config::AlphaCurveConfig {
        abort 0
    }

    public fun to_vector(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): vector<u64> {
        abort 0
    }

    public fun create_from_vector(
        arg0: &vector<u64>
    ): hypemarket_core::alpha_curve_config::AlphaCurveConfig {
        abort 0
    }

    public fun get_T0(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_T1(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_T2(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_alpha0_bps(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_alpha1_bps(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_alpha2_bps(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_c1_fp(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }

    public fun get_c2_fp(
        arg0: &hypemarket_core::alpha_curve_config::AlphaCurveConfig
    ): u64 {
        abort 0
    }
}
