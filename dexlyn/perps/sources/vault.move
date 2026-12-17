/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::vault`.
/// Signatures only; all function bodies abort.
module dexlyn::vault {

    struct Vault<phantom T0, phantom T1> has key {
        coin_store: supra_framework::coin::Coin<T1>,
    }

    public(friend) fun deposit_vault<T0, T1>(
        arg0: supra_framework::coin::Coin<T1>
    ) {
        abort 0
    }

    public fun register_vault<T0, T1>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun vault_balance<T0, T1>(): u64 {
        abort 0
    }

    public(friend) fun withdraw_vault<T0, T1>(
        arg0: u64
    ): supra_framework::coin::Coin<T1> {
        abort 0
    }
}
