/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::token_vault`.
/// Signatures only; all function bodies abort.
module dfmm_framework::token_vault {

    struct LockLimit has copy, drop, store {
        min: u64,
        max: u64,
        global_max: u64,
    }

    struct LockLimitSetEvent has drop, store {
        token_address: address,
        min: u64,
        max: u64,
        global_max: u64,
    }

    struct ReleaseLimit has copy, drop, store {
        min: u64,
        max: u64,
    }

    struct ReleaseLimitSetEvent has drop, store {
        token_address: address,
        min: u64,
        max: u64,
    }

    struct ReleaseStateEvent has drop, store {
        release_enabled: bool,
    }

    struct TokenBridgeUpdatedEvent has drop, store {
        token_bridge_address: address,
    }

    struct TokenInfo has copy, drop, store {
        lock_limit: dfmm_framework::token_vault::LockLimit,
        release_limit: dfmm_framework::token_vault::ReleaseLimit,
    }

    struct TokenLimitsSetEvent has drop, store {
        token_address: address,
        lock_min: u64,
        lock_max: u64,
        lock_global_max: u64,
        release_min: u64,
        release_max: u64,
    }

    struct TokenRegisteredEvent has drop, store {
        token_address: address,
        store_address: address,
        lock_min: u64,
        lock_max: u64,
        lock_global_max: u64,
        release_min: u64,
        release_max: u64,
    }

    struct TokenVaultState has key {
        is_paused: bool,
        release_enabled: bool,
        admin_address: address,
        token_bridge_address: address,
        vault_signer_capability: supra_framework::account::SignerCapability,
        token_info: supra_framework::smart_table::SmartTable<address, dfmm_framework::token_vault::TokenInfo>,
    }

    struct TokensLockedEvent has drop, store {
        token_address: address,
        amount: u64,
    }

    struct TokensReleasedEvent has drop, store {
        token_address: address,
        amount: u64,
    }

    struct VaultPausedStateEvent has drop, store {
        is_paused: bool,
    }

    #[view]
    public fun admin_address(): address {
        abort 0
    }

    #[view]
    public fun is_release_enabled(): bool {
        abort 0
    }

    #[view]
    public fun is_token_registered(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_vault_paused(): bool {
        abort 0
    }

    #[view]
    public fun lock_limits(
        arg0: address
    ): dfmm_framework::token_vault::LockLimit {
        abort 0
    }

    public fun lock_tokens(
        arg0: &signer,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    #[view]
    public fun locked_token_balance(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun register_token(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun release_limits(
        arg0: address
    ): dfmm_framework::token_vault::ReleaseLimit {
        abort 0
    }

    public fun release_tokens(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public entry fun set_lock_limits(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun set_pause_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_release_limits(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_release_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_token_bridge_address(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_token_limits(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun token_bridge_address(): address {
        abort 0
    }

    #[view]
    public fun vault_address(): address {
        abort 0
    }

}
