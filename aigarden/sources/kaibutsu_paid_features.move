/// Interface extracted from Supra mainnet ABI for `0xff780a232705c6137cb00421ad07a604651d1d49fc0ea7dc2c2c271f65877a5b::PaidFeaturesMint`.
/// Signatures only (not original source); all function bodies abort.
module kaibutsu_paid_features::PaidFeaturesMint {

    struct Config has key {
        admin: address,
        battle_price: u64,
        sidequest_price: u64,
    }

    struct FeaturePaidEvent has drop, store {
        payer: address,
        feature: vector<u8>,
        target_ref: vector<u8>,
        amount: u64,
    }

    struct GlobalEvents has key {
        feature_paid_events: supra_framework::event::EventHandle<kaibutsu_paid_features::PaidFeaturesMint::FeaturePaidEvent>,
    }

    struct PaymentConfig has key {
        payees: vector<address>,
        percentages: vector<u64>,
    }

    #[view]
    public fun get_admin(
    ): address {
        abort 0
    }

    #[view]
    public fun get_prices_base_units(
    ): (u64, u64) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun pay_for_battle(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun pay_for_sidequest(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_payment_config(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_prices_base_units(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_prices_supra(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }
}
