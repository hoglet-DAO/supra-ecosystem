/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::utils`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::utils {

    public fun announcement_digest(
        arg0: address,
        arg1: u32
    ): vector<u8> {
        abort 0
    }

    public fun eth_signed_message_hash(
        arg0: &vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun extract_from_bytes(
        arg0: &vector<u8>,
        arg1: u64,
        arg2: u64
    ): vector<u8> {
        abort 0
    }

    public fun extract_from_bytes_reversed(
        arg0: &vector<u8>,
        arg1: u64,
        arg2: u64
    ): vector<u8> {
        abort 0
    }

    public fun fill_vector<T0: copy + drop>(
        arg0: &mut vector<T0>,
        arg1: T0,
        arg2: u64
    ) {
        abort 0
    }

    public fun get_version(): u8 {
        abort 0
    }

    public fun ism_checkpoint_hash(
        arg0: address,
        arg1: u32,
        arg2: vector<u8>,
        arg3: u32,
        arg4: vector<u8>
    ): vector<u8> {
        abort 0
    }

    public fun ism_domain_hash(
        arg0: address,
        arg1: u32
    ): vector<u8> {
        abort 0
    }

    public fun secp256k1_recover_ethereum_address(
        arg0: &vector<u8>,
        arg1: &vector<u8>
    ): supra_framework::option::Option<vector<u8>> {
        abort 0
    }

    public fun signature_and_recovery_id(
        arg0: &vector<u8>
    ): (supra_framework::secp256k1::ECDSASignature, u8) {
        abort 0
    }
}
