/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::merkle_tree`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::merkle_tree {

    struct MerkleTree has copy, drop, store {
        branch: vector<vector<u8>>,
        count: u64,
    }

    public fun count(
        arg0: &dexlyn_bridge_core::merkle_tree::MerkleTree
    ): u64 {
        abort 0
    }

    public fun insert(
        arg0: &mut dexlyn_bridge_core::merkle_tree::MerkleTree,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public fun new(): dexlyn_bridge_core::merkle_tree::MerkleTree {
        abort 0
    }

    public fun root(
        arg0: &dexlyn_bridge_core::merkle_tree::MerkleTree
    ): vector<u8> {
        abort 0
    }

    public fun root_with_ctx(
        arg0: &dexlyn_bridge_core::merkle_tree::MerkleTree,
        arg1: &vector<vector<u8>>
    ): vector<u8> {
        abort 0
    }
}
