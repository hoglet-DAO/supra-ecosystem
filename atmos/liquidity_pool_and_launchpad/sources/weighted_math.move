/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::weighted_math`.
/// Signatures only; all function bodies abort.
module atmos_swap::weighted_math {

    public fun calc_in_given_out(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: &vector<u64>,
        arg4: &vector<atmos_swap::fixed_point64::FixedPoint64>
    ): u64 {
        abort 0
    }

    public fun calc_in_given_out_weights_u64(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: &vector<u64>,
        arg4: &vector<u64>
    ): u64 {
        abort 0
    }

    public fun calc_out_given_in(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: &vector<u64>,
        arg4: &vector<atmos_swap::fixed_point64::FixedPoint64>
    ): u64 {
        abort 0
    }

    public fun calc_out_given_in_weights_u64(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: &vector<u64>,
        arg4: &vector<u64>
    ): u64 {
        abort 0
    }

    public fun compute_asset_amount_to_return(
        arg0: u64,
        arg1: u64,
        arg2: u64
    ): u64 {
        abort 0
    }

    public fun compute_invariant(
        arg0: &vector<u64>,
        arg1: &vector<atmos_swap::fixed_point64::FixedPoint64>
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun compute_invariant_weights_u64(
        arg0: &vector<u64>,
        arg1: &vector<u64>
    ): atmos_swap::fixed_point64::FixedPoint64 {
        abort 0
    }

    public fun compute_pool_tokens_issued(
        arg0: &vector<u64>,
        arg1: &vector<u64>,
        arg2: u64
    ): (u64, vector<u64>) {
        abort 0
    }
}
