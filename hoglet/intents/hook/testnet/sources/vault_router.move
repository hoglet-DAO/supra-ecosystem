/// Interface derived from the project testnet source for `hoglet_intents_hook::vault_router`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_hook::vault_router {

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

    public entry fun withdraw(user: &signer, token: address, amount: u64) {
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
