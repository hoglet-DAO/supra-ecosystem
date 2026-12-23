/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::ism_metadata`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::ism_metadata {

    public fun merkle_index(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun merkle_index_u32(
        arg0: &vector<u8>
    ): u32 {
        abort 0
    }

    public fun merkle_root(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun origin_mailbox(
        arg0: &vector<u8>
    ): address {
        abort 0
    }

    public fun signature_at(
        arg0: &vector<u8>,
        arg1: u64
    ): vector<u8> {
        abort 0
    }
}
