/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::msg_utils`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::msg_utils {

    public fun body(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun dest_domain(
        arg0: &vector<u8>
    ): u32 {
        abort 0
    }

    public fun extract_module_name_from_body(
        arg0: &vector<u8>
    ): supra_framework::string::String {
        abort 0
    }

    public fun format_message_into_bytes(
        arg0: u8,
        arg1: u32,
        arg2: u32,
        arg3: address,
        arg4: u32,
        arg5: vector<u8>,
        arg6: vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun id(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun nonce(
        arg0: &vector<u8>
    ): u32 {
        abort 0
    }

    public fun origin_domain(
        arg0: &vector<u8>
    ): u32 {
        abort 0
    }

    public fun recipient(
        arg0: &vector<u8>
    ): address {
        abort 0
    }

    public fun sender(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun version(
        arg0: &vector<u8>
    ): u8 {
        abort 0
    }
}
