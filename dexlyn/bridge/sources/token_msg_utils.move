/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::token_msg_utils`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::token_msg_utils {

    public fun amount(
        arg0: &vector<u8>
    ): u256 {
        abort 0
    }

    public fun format_token_message_into_bytes(
        arg0: dexlyn_bridge_core::h256::H256,
        arg1: u256,
        arg2: vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun metadata(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun recipient(
        arg0: &vector<u8>
    ): address {
        abort 0
    }

    public fun token_id(
        arg0: &vector<u8>
    ): u256 {
        abort 0
    }
}
