/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::token_bridge_codec`.
/// Signatures only; all function bodies abort.
module dfmm_framework::token_bridge_codec {

    public(friend) fun parse_header_fields(
        arg0: &vector<u8>
    ): (vector<u8>, vector<u8>, vector<u8>) {
        abort 0
    }

    public(friend) fun parse_transfer_details(
        arg0: &vector<u8>
    ): (vector<u8>, u64, u64, u64, vector<u8>) {
        abort 0
    }

    public(friend) fun rlp_encode_message_data(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: vector<u8>,
        arg8: bool
    ): vector<u8> {
        abort 0
    }

}
