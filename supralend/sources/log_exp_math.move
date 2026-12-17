/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::log_exp_math`.
/// Signatures only (not original source); all function bodies abort.
module supralend::log_exp_math {

    public fun exp(
        arg0: u8,
        arg1: supralend::fixed_point64::FixedPoint64
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun ln(
        arg0: supralend::fixed_point64::FixedPoint64
    ): (u8, supralend::fixed_point64::FixedPoint64) {
        abort 0
    }

    public fun log2(
        arg0: supralend::fixed_point64::FixedPoint64
    ): (u8, supralend::fixed_point64::FixedPoint64) {
        abort 0
    }

    public fun pow(
        arg0: supralend::fixed_point64::FixedPoint64,
        arg1: supralend::fixed_point64::FixedPoint64
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun pow_down(
        arg0: supralend::fixed_point64::FixedPoint64,
        arg1: supralend::fixed_point64::FixedPoint64
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun pow_up(
        arg0: supralend::fixed_point64::FixedPoint64,
        arg1: supralend::fixed_point64::FixedPoint64
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }
}
