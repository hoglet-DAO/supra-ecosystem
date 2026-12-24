/// Interface extracted from Supra mainnet ABI for `0x4dda7f4c66c969a1a10cd515a7837ed4b46623ac1550cb493eebd24e24be7f29::PaidFeaturesMint`.
/// Signatures only (not original source); all function bodies abort.
module tiny_legends_paid_features::PaidFeaturesMint {

    struct Config has key {
        admin: address,
        battle_price: u64,
        sidequest_price: u64,
    }

    struct FeaturePaidEvent has drop, store {
        payer: address,
        feature: vector<u8>,
        amount: u64,
    }

    struct GlobalEvents has key {
        feature_paid_events: supra_framework::event::EventHandle<tiny_legends_paid_features::PaidFeaturesMint::FeaturePaidEvent>,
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

    public entry fun pay_for_feature(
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

    public entry fun set_prices_supra(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }
}
