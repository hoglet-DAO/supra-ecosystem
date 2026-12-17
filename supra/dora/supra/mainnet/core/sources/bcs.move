/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::bcs`.
/// Signatures only; all function bodies abort.
module supra_oracle::bcs {

    struct BCS has copy, drop, store {
        bytes: vector<u8>,
    }

    public fun into_remainder_bytes(
        arg0: supra_oracle::bcs::BCS
    ): vector<u8> {
        abort 0
    }

    public fun new(
        arg0: vector<u8>
    ): supra_oracle::bcs::BCS {
        abort 0
    }

    public fun peel_bool(
        arg0: &mut supra_oracle::bcs::BCS
    ): bool {
        abort 0
    }

    public fun peel_u128(
        arg0: &mut supra_oracle::bcs::BCS
    ): u128 {
        abort 0
    }

    public fun peel_u16(
        arg0: &mut supra_oracle::bcs::BCS
    ): u16 {
        abort 0
    }

    public fun peel_u32(
        arg0: &mut supra_oracle::bcs::BCS
    ): u32 {
        abort 0
    }

    public fun peel_u64(
        arg0: &mut supra_oracle::bcs::BCS
    ): u64 {
        abort 0
    }

    public fun peel_u8(
        arg0: &mut supra_oracle::bcs::BCS
    ): u8 {
        abort 0
    }

    public fun peel_vec_bool(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<bool> {
        abort 0
    }

    public fun peel_vec_length(
        arg0: &mut supra_oracle::bcs::BCS
    ): u64 {
        abort 0
    }

    public fun peel_vec_u128(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<u128> {
        abort 0
    }

    public fun peel_vec_u16(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<u16> {
        abort 0
    }

    public fun peel_vec_u32(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<u32> {
        abort 0
    }

    public fun peel_vec_u64(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<u64> {
        abort 0
    }

    public fun peel_vec_u8(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<u8> {
        abort 0
    }

    public fun peel_vec_vec_u8(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<vector<u8>> {
        abort 0
    }

    public fun peel_vec_vec_vec_u8(
        arg0: &mut supra_oracle::bcs::BCS
    ): vector<vector<vector<u8>>> {
        abort 0
    }

    public fun to_bytes<T0>(
        arg0: &T0
    ): vector<u8> {
        abort 0
    }

}
