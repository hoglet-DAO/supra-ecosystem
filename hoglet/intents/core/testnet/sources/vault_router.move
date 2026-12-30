/// Interface derived from the project testnet source for `hoglet_intents_core::vault_router`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::vault_router {

    struct RouterDeposited has drop, store {
        user: address,
        token: address,
        vault_kind: u8,
        amount_requested: u64,
        amount_debited: u64,
        amount_credited: u64,
    }

    struct RouterWithdrawn has drop, store {
        user: address,
        token: address,
        vault_kind: u8,
        amount_requested: u64,
        amount_debited: u64,
        amount_received: u64,
    }

    public entry fun deposit(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public entry fun deposit_supra_coin(user: &signer, amount: u64) {
        abort 0
    }

    public entry fun withdraw(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public(friend) fun assert_no_withdraw_hook(owner: address, token: address) {
        abort 0
    }

    public(friend) fun deposit_and_lock_for_order( user_addr: address, fa: supra_framework::fungible_asset::FungibleAsset, ): u64 {
        abort 0
    }

    public(friend) fun debit_locked_for_fill( maker: address, token: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun unlock_to_free(maker: address, token: address, amount: u64) {
        abort 0
    }

    public(friend) fun unlock_and_withdraw_to(maker: address, token: address, amount: u64) {
        abort 0
    }

    public(friend) fun debit_for_settlement( maker: address, token: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun credit_for_settlement( token: address, recipient: address, fa: supra_framework::fungible_asset::FungibleAsset, ): u64 {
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
    public fun vault_kind_none(): u8 {
        abort 0
    }

    #[view]
    public fun vault_kind_of(token: address): u8 {
        abort 0
    }

    #[view]
    public fun balance_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun available_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun locked_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_deposited_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun flash_config_of(token: address): (bool, u64) {
        abort 0
    }

    #[view]
    public fun vault_address_of(token: address): address {
        abort 0
    }

    #[view]
    public fun token_profile(owner: address, token: address): u8 {
        abort 0
    }

}
