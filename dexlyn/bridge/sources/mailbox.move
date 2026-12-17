/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::mailbox`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::mailbox {

    struct DispatchEvent has drop, store {
        message_id: vector<u8>,
        sender: address,
        dest_domain: u32,
        recipient: vector<u8>,
        block_height: u64,
        transaction_hash: vector<u8>,
        message: vector<u8>,
    }

    struct InsertedIntoTree has drop, store {
        message_id: vector<u8>,
        index: u64,
        sender: address,
        block_height: u64,
        transaction_hash: vector<u8>,
    }

    struct IsmSetEvent has drop, store {
        message_id: vector<u8>,
        origin_domain: u32,
        sender: address,
        recipient: address,
    }

    struct MailBoxState has store, key {
        owner_address: address,
        pending_owner_address: address,
        local_domain: u32,
        tree: dexlyn_bridge_core::merkle_tree::MerkleTree,
        delivered: supra_framework::table::Table<vector<u8>, bool>,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct ProcessEvent has drop, store {
        message_id: vector<u8>,
        origin_domain: u32,
        sender: vector<u8>,
        recipient: address,
        block_height: u64,
        transaction_hash: vector<u8>,
    }

    public entry fun accept_ownership(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun delivered(
        arg0: vector<u8>
    ): bool {
        abort 0
    }

    public fun dispatch<T0>(
        arg0: u32,
        arg1: vector<u8>,
        arg2: &dexlyn_bridge_core::router::RouterCap<T0>
    ): vector<u8> {
        abort 0
    }

    public fun dispatch_with_gas<T0>(
        arg0: &signer,
        arg1: u32,
        arg2: vector<u8>,
        arg3: u256,
        arg4: &dexlyn_bridge_core::router::RouterCap<T0>
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_default_ism(): address {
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

    public fun handle_message<T0>(
        arg0: vector<u8>,
        arg1: vector<u8>,
        arg2: &dexlyn_bridge_core::router::RouterCap<T0>
    ) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: u32
    ) {
        abort 0
    }

    #[view]
    public fun local_domain(): u32 {
        abort 0
    }

    #[view]
    public fun outbox_get_count(): u32 {
        abort 0
    }

    #[view]
    public fun outbox_get_root(): vector<u8> {
        abort 0
    }

    #[view]
    public fun outbox_get_tree(): dexlyn_bridge_core::merkle_tree::MerkleTree {
        abort 0
    }

    #[view]
    public fun outbox_latest_checkpoint(): (vector<u8>, u32) {
        abort 0
    }

    #[view]
    public fun owner(): address {
        abort 0
    }

    #[view]
    public fun recipient_module_name(
        arg0: address
    ): vector<u8> {
        abort 0
    }

    public entry fun transfer_ownership(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
