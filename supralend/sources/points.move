/// Interface extracted from Supra mainnet ABI for `0x34a7ba846d2fbcdb35e36e5c4f6bd3860cb44e615172180ba888fa76584c9439::points`.
/// Signatures only (not original source); all function bodies abort.
module supralend::points {

    struct CoinpointsMap has key {
        coin_points_map: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supralend::fixed_point64::FixedPoint64>,
    }

    struct MultiplierMap has key {
        multiplier_map: supra_framework::simple_map::SimpleMap<u64, u64>,
    }

    struct ReferralPoints has key {
        points_per_referral: u64,
    }

    struct ReferrerMap has key {
        referrer: supra_framework::simple_map::SimpleMap<address, address>,
    }

    struct UserPoints has key {
        lend_points_per_day: supralend::fixed_point64::FixedPoint64,
        borrow_points_per_day: supralend::fixed_point64::FixedPoint64,
        total_points: supralend::fixed_point64::FixedPoint64,
        last_updated_seconds: u64,
        start_time: u64,
        multiplier_bps: u64,
    }

    struct UserReferrals has key {
        referred_addresses: vector<address>,
    }

    struct UserReferralsAndPoints has drop, store {
        referred_address: address,
        total_points: u64,
    }

    public entry fun add_referral(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_referral(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_coin_points(
        arg0: supra_framework::string::String
    ): supralend::fixed_point64::FixedPoint64 {
        abort 0
    }

    #[view]
    public fun get_user_points(
        arg0: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_user_referral_points(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_referrals(
        arg0: address
    ): vector<supralend::points::UserReferralsAndPoints> {
        abort 0
    }

    public entry fun set_coin_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_coin_points_fa(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun set_coin_points_fa_new(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun set_multiplier_points_threshold(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_referral_points(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun update_borrow_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun update_coin_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun update_lend_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun update_repay_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public(friend) fun update_user_points(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ): bool {
        abort 0
    }

    public(friend) fun update_withdraw_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }
}
