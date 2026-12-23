/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::stable_math`.
/// Signatures only; all function bodies abort.
module atmos_swap::stable_math {

    public fun calc_in_given_out(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: &vector<u128>
    ): u128 {
        abort 0
    }

    public fun calc_out_given_in(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u128,
        arg4: &vector<u128>
    ): u128 {
        abort 0
    }

    public fun compute_invariant(
        arg0: &vector<u128>,
        arg1: u64
    ): u256 {
        abort 0
    }
}
