/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::multisig_ism`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::multisig_ism {

    struct ISM has store, key {
        validators_per_domain: supra_framework::simple_map::SimpleMap<u32, dexlyn_bridge_core::multisig_ism::ValidatorsAndThreshold>,
        owner: address,
        pending_owner: address,
    }

    struct MessageDecode has drop, store {
        origin_mailbox: address,
        origin_domain: u32,
        merkle_root: vector<u8>,
        nonce: u32,
        message_id: vector<u8>,
        digest: vector<u8>,
        signature: vector<u8>,
    }

    struct MessageDecode_1 has drop, store {
        origin_mailbox: address,
        origin_domain: u32,
        merkle_root: vector<u8>,
        nonce: u32,
        message_id: vector<u8>,
        digest: vector<u8>,
        signature: vector<u8>,
        signer_address: address,
    }

    struct MessageDecode_2 has drop, store {
        origin_mailbox: address,
        origin_domain: u32,
        merkle_root: vector<u8>,
        nonce: u32,
        message_id: vector<u8>,
        digest: vector<u8>,
        signature: vector<u8>,
        signer_address: vector<u8>,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct ValidatorsAndThreshold has store {
        validators: vector<address>,
        threshold: u64,
    }

    entry fun accept_ownership(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_module_type(): u64 {
        abort 0
    }

    #[view]
    public fun get_owner_address(): address {
        abort 0
    }

    #[view]
    public fun get_pending_owner_address(): address {
        abort 0
    }

    public entry fun set_validators_and_threshold(
        arg0: &signer,
        arg1: vector<address>,
        arg2: u64,
        arg3: u32
    ) {
        abort 0
    }

    entry fun transfer_ownership(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun validators_and_threshold(
        arg0: u32
    ): (vector<address>, u64) {
        abort 0
    }

    public fun verify(
        arg0: &vector<u8>,
        arg1: &vector<u8>
    ): bool {
        abort 0
    }
}
