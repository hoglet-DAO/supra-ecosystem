/// Interface extracted from Supra mainnet ABI for `0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::supra_util`.
/// Signatures only; all function bodies abort.
module supra_addr::supra_util {

    public fun ensure_object_owner<T0: key>(
        arg0: supra_framework::object::Object<T0>,
        arg1: &signer
    ) {
        abort 0
    }

    public(friend) fun get_random_numbers(
        arg0: vector<u8>,
        arg1: u8,
        arg2: u64
    ): vector<u256> {
        abort 0
    }

    public(friend) fun message_hash(
        arg0: u64,
        arg1: u64,
        arg2: address,
        arg3: u8,
        arg4: u64
    ): vector<u8> {
        abort 0
    }

    public(friend) fun verify_signature(
        arg0: vector<u8>,
        arg1: vector<u8>,
        arg2: vector<u8>
    ): bool {
        abort 0
    }

}
