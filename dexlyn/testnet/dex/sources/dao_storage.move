/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::dao_storage`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::dao_storage {

    struct CoinDepositedEvent<phantom T0, phantom T1, phantom T2> has drop, store {
        x_val: u64,
        y_val: u64,
    }

    struct CoinDepositedEventV2 has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        x_val: u64,
        y_val: u64,
    }

    struct CoinWithdrawnEvent<phantom T0, phantom T1, phantom T2> has drop, store {
        x_val: u64,
        y_val: u64,
    }

    struct CoinWithdrawnEventV2 has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
        x_val: u64,
        y_val: u64,
    }

    struct Storage<phantom T0, phantom T1, phantom T2> has key {
        coin_x: supra_framework::coin::Coin<T0>,
        coin_y: supra_framework::coin::Coin<T1>,
    }

    struct StorageCreatedEvent<phantom T0, phantom T1, phantom T2> has drop, store {
        dummy_field: bool,
    }

    struct StorageCreatedEventV2 has drop, store {
        pair_x: std::string::String,
        pair_y: std::string::String,
        curve: std::string::String,
    }

    public fun collect_protocol_fees_by_collector<T0, T1, T2>(
        arg0: &signer,
        arg1: address
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

    public(friend) fun deposit<T0, T1, T2>(
        arg0: address,
        arg1: supra_framework::coin::Coin<T0>,
        arg2: supra_framework::coin::Coin<T1>
    ) {
        abort 0
    }

    #[view]
    public fun get_accrued_dao_fee<T0, T1, T2>(
        arg0: address
    ): (u64, u64) {
        abort 0
    }

    public(friend) fun register<T0, T1, T2>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun withdraw<T0, T1, T2>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ): (supra_framework::coin::Coin<T0>, supra_framework::coin::Coin<T1>) {
        abort 0
    }

}
