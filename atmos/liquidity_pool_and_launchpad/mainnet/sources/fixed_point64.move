/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::fixed_point64`.
/// Signatures only; all function bodies abort.
module atmos_swap::fixed_point64 {

    struct FixedPoint64 has copy, drop, store {
        v: u128,
    }

    public fun add(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun add_fp(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun add_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun compare(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): u8 {
        abort 0
    }

    public fun decode(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): u64 {
        abort 0
    }

    public fun decode_round_down(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): u64 {
        abort 0
    }

    public fun decode_round_up(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): u64 {
        abort 0
    }

    public fun div(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun div_fp(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun div_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun encode(
        arg0: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun eq(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun fraction(
        arg0: u64,
        arg1: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun fraction_u128(
        arg0: u128,
        arg1: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun from_u128(
        arg0: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun gt(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun gte(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun is_zero(
        arg0: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun lt(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun lte(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): bool {
        abort 0
    }

    public fun max(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): &atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun min(
        arg0: &atmos_swap::fixed_point64::FixedPoint64,
        arg1: &atmos_swap::fixed_point64::FixedPoint64
    ): &atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun mul(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun mul_div_fp(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64,
        arg2: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun mul_div_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u128,
        arg2: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun mul_fp(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun mul_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun one(): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun sub(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun sub_fp(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: atmos_swap::fixed_point64::FixedPoint64
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun sub_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64,
        arg1: u128
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun to_u128(
        arg0: atmos_swap::fixed_point64::FixedPoint64
    ): u128 {
        abort 0
    }

    public fun zero(): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }
}
