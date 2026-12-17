/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::merkle_tree`.
/// Signatures only; all function bodies abort.
module dfmm_framework::merkle_tree {

    public fun compare_vector_greater_than(
        arg0: &vector<u8>,
        arg1: &vector<u8>
    ): u8 {
        abort 0
    }

    public fun ensure_multileaf_merkle_proof_lengths<T0: drop>(
        arg0: vector<vector<u8>>,
        arg1: vector<bool>,
        arg2: vector<T0>
    ) {
        abort 0
    }

    public fun generate_merkle_tree(
        arg0: vector<vector<u8>>
    ): vector<u8> {
        abort 0
    }

    public fun get_immediate_root_hash(
        arg0: &vector<u8>,
        arg1: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun is_valid_multileaf_merkle_proof(
        arg0: vector<vector<u8>>,
        arg1: vector<bool>,
        arg2: vector<vector<u8>>,
        arg3: vector<u8>
    ): bool {
        abort 0
    }

    public fun verify_merkle_tree(
        arg0: vector<u8>,
        arg1: vector<vector<u8>>,
        arg2: vector<u8>
    ): bool {
        abort 0
    }

}
