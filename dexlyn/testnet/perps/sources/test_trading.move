/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::test_trading`.
/// Signatures only; all function bodies abort.
module dexlyn::test_trading {

    struct FaucetEvent has copy, drop, store {
        amount: u64,
    }

    struct FaucetEvents has key {
        faucet_events: supra_framework::event::EventHandle<dexlyn::test_trading::FaucetEvent>,
    }

    struct TEST_USDC has drop, store {
        dummy_field: bool,
    }

    struct TEST_USDC2 has drop, store {
        dummy_field: bool,
    }

    struct TEST_USDC_INFO<phantom T0> has store, key {
        mint_cap: supra_framework::coin::MintCapability<T0>,
        limit_faucet: bool,
        limit_faucet_amount: u64,
        last_faucet: supra_framework::table::Table<address, u64>,
        faucet_amount: supra_framework::table::Table<address, u64>,
    }

    public entry fun faucet_coin<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_limit_faucet<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_limit_faucet_amount<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
