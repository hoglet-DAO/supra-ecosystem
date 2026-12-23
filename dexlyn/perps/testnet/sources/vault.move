/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::vault`.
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

    public fun is_vault_registered<T0, T1>(): bool {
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
