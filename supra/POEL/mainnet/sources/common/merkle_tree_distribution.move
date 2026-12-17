/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::merkle_tree_distribution`.
/// Signatures only; all function bodies abort.
module dfmm_framework::merkle_tree_distribution {

    struct AdminUpdated has copy, drop, store {
        new_admin: address,
    }

    struct Claimed has copy, drop, store {
        to: address,
        amount: u64,
    }

    struct Deposit has copy, drop, store {
        account: address,
        amount: u64,
    }

    struct RewardDistributorController has key {
        extend_ref: supra_framework::object::ExtendRef,
        vault_signer_cap: supra_framework::account::SignerCapability,
    }

    struct RootUpdated has copy, drop, store {
        new_root: vector<u8>,
        prev_root: vector<u8>,
    }

    struct State has key {
        current_root: vector<u8>,
        claimed_tokens: supra_framework::table::Table<address, u64>,
        admin: address,
        total_claimed_tokens: u64,
        vault_address: address,
    }

    struct Withdrawal has copy, drop, store {
        to: address,
        amount: u64,
    }

    public entry fun claim_rewards(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun deposit(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_admin_address(): address {
        abort 0
    }

    #[view]
    public fun get_claimed_total(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_owner_address(): address {
        abort 0
    }

    #[view]
    public fun get_root_value(): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_total_claimed(): u64 {
        abort 0
    }

    #[view]
    public fun get_vault_address(): address {
        abort 0
    }

    #[view]
    public fun get_vault_balance(): u64 {
        abort 0
    }

    public entry fun update_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_root(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

}
