/// The global config for dexlyn_swap: fees and manager accounts (admins).
module dexlyn_swap::global_config {

    /// Get DAO admin address.
    public fun get_dao_admin(): address {
        abort 0
    }

    /// Get emergency admin address.
    public fun get_emergency_admin(): address {
        abort 0
    }

    /// Get fee admin address.
    public fun get_fee_admin(): address {
        abort 0
    }

    /// Get default fee for pool.
    /// IMPORTANT: use functions in Liquidity Pool module as pool fees could be different from default ones.
    public fun get_default_fee<Curve>(): u64 {
        abort 0
    }

    /// Get default DAO fee.
    public fun get_default_dao_fee(): u64 {
        abort 0
    }

    #[view]
    public fun get_global_config_addr(): address {
        abort 0
    }

    struct GlobalConfig has key {
        dao_admin_address: address,
        emergency_admin_address: address,
        fee_admin_address: address,
        default_uncorrelated_fee: u64,
        default_stable_fee: u64,
        default_dao_fee: u64,
    }

    struct ObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct UpdateDefaultDaoFeeEvent has drop, store {
        fee: u64,
    }

    struct UpdateDefaultFeeEvent has drop, store {
        fee: u64,
    }

    struct UpdateDefaultStableFeeEvent has drop, store {
        fee: u64,
    }

    struct UpdateDefaultUncorrelatedFeeEvent has drop, store {
        fee: u64,
    }

    public fun assert_valid_dao_fee(
        arg0: u64
    ) {
        abort 0
    }

    public fun assert_valid_fee(
        arg0: u64
    ) {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun set_dao_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_default_dao_fee(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_default_fee<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_emergency_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_fee_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
