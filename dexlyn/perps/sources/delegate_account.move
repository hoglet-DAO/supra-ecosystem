/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::delegate_account`.
/// Signatures only; all function bodies abort.
module dexlyn::delegate_account {

    struct DelegateAccount<phantom T0> has key {
        addresses: vector<address>,
        vault: supra_framework::coin::Coin<T0>,
    }

    struct DelegateAccountVaultEvent has drop, store {
        user: address,
        amount: u64,
        event_type: u64,
    }

    public fun deposit<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun deposit_from_trading<T0>(
        arg0: address,
        arg1: supra_framework::coin::Coin<T0>
    ) {
        abort 0
    }

    public fun initialize_module(
        arg0: &signer
    ) {
        abort 0
    }

    public fun is_active<T0>(
        arg0: address
    ): bool {
        abort 0
    }

    public fun is_registered<T0>(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public fun register<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun unregister<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun view_user_delegate_balance<T0>(
        arg0: address
    ): u64 {
        abort 0
    }

    public fun withdraw<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun withdraw_to_trading<T0>(
        arg0: address,
        arg1: u64
    ): supra_framework::coin::Coin<T0> {
        abort 0
    }
}
