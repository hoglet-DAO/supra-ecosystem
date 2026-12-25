/// Interface derived from the project mainnet source for `hoglet_intents_xchain::xchain_vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_vault {

    struct XChainTokenVaultState has store {
        vault_address: address,
        signer_cap: supra_framework::account::SignerCapability,
        balances: supra_framework::table::Table<address, u64>,
        locked: supra_framework::table::Table<address, u64>,
        total_deposited: u64,
        total_locked: u64,
        enabled: bool,
        max_locked: u64,
        profile: u8,
    }

    struct XChainVaultManager has key {
        vaults: supra_framework::table::Table<address, XChainTokenVaultState>,
    }

    struct XChainTokenRegistered has drop, store {
        token: address,
        vault_address: address,
        max_locked: u64,
        profile: u8,
    }

    struct XChainTokenEnabledUpdated has drop, store {
        token: address,
        enabled: bool,
    }

    struct XChainMaxLockedUpdated has drop, store {
        token: address,
        max_locked: u64,
    }

    struct XChainVaultCreated has drop, store {
        token: address,
        vault_address: address,
    }

    struct XChainDeposited has drop, store {
        user: address,
        token: address,
        amount_requested: u64,
        amount_debited: u64,
        amount_credited: u64,
        new_balance: u64,
    }

    struct XChainWithdrawn has drop, store {
        user: address,
        token: address,
        amount_requested: u64,
        amount_debited: u64,
        amount_received: u64,
        new_balance: u64,
    }

    struct XChainLocked has drop, store {
        owner: address,
        token: address,
        amount: u64,
    }

    struct XChainUnlocked has drop, store {
        owner: address,
        token: address,
        amount: u64,
    }

    struct XChainLockSpent has drop, store {
        owner: address,
        token: address,
        amount: u64,
        solver: address,
        treasury: address,
        fee_requested: u64,
        solver_received: u64,
        fee_received: u64,
    }

    public entry fun register_token(admin: &signer, token: address, max_locked: u64) {
        abort 0
    }

    public entry fun set_token_enabled(admin: &signer, token: address, enabled: bool) {
        abort 0
    }

    public entry fun set_max_locked(admin: &signer, token: address, max_locked: u64) {
        abort 0
    }

    public entry fun deposit(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public entry fun withdraw(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public(friend) fun lock( owner: address, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun unlock( owner: address, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun spend_locked( owner: address, token: address, amount: u64, solver: address, fee: u64, treasury: address, ): (u64, u64) {
        abort 0
    }

    public fun assert_token_enabled(token: address): address {
        abort 0
    }

    #[view]
    public fun is_token_registered(token: address): bool {
        abort 0
    }

    #[view]
    public fun is_token_enabled(token: address): bool {
        abort 0
    }

    #[view]
    public fun vault_for_token(token: address): address {
        abort 0
    }

    #[view]
    public fun max_locked_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun profile_of(token: address): u8 {
        abort 0
    }

    #[view]
    public fun token_config_of(token: address): (address, bool, u64, u8) {
        abort 0
    }

    #[view]
    public fun balance_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun locked_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun available_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_deposited_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_locked_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun vault_store_balance_of(token: address): u64 {
        abort 0
    }

}
