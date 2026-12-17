/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::h256`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::h256 {

    struct H256 has drop, store {
        inner: vector<u8>,
    }

    public fun from_bytes(
        arg0: &vector<u8>
    ): dexlyn_bridge_core::h256::H256 {
        abort 0
    }

    public fun to_bytes(
        arg0: &dexlyn_bridge_core::h256::H256
    ): vector<u8> {
        abort 0
    }
}
