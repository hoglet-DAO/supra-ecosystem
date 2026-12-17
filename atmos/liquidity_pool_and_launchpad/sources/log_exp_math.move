/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::log_exp_math`.
/// Signatures only; all function bodies abort.
module atmos_swap::log_exp_math {

    public fun exp(
        arg0: u8,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun floor_log2(
        arg0: u256
    ): u8 {
        abort 0
    }

    public fun ln(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): (u8, atmos_swap::fixed_point64::FixedPoint64) {
        abort 0
    }

    public fun log2(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): (u8, atmos_swap::fixed_point64::FixedPoint64) {
        abort 0
    }

    public fun min(
        arg0: u256,
        arg1: u256
    ): u256 {
        abort 0
    }

    public fun pow(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun pow_down(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun pow_up(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun sqrt(
        arg0: u256
    ): u256 {
        abort 0
    }
}
