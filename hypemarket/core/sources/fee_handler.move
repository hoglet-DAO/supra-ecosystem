/// Interface extracted from Supra mainnet ABI for `0xbe08b388cc1a21ba8d8a514c1857369f4908d4b478bb8d66a369bfb9ca5a2da8::fee_handler`.
/// Signatures only (not original source); all function bodies abort.
module hypemarket_core::fee_handler {

    struct FeeClaimed has drop, store {
        market: address,
        user: address,
        fee_amount: u64,
    }

    struct FeeData has key {
        market_data: supra_framework::table::Table<address, hypemarket_core::fee_handler::MarketInfo>,
        user_fee_data: supra_framework::table::Table<hypemarket_core::fee_handler::UserTokenKey, hypemarket_core::fee_handler::UserFeeState>,
        value_ref: supra_framework::object::ExtendRef,
        vault_address: address,
    }

    struct FeeReceived has drop, store {
        market: address,
        fee_amount: u64,
        accumulated_fee_per_share_x9: u64,
    }

    struct FeesClaimed has drop, store {
        market: address,
        user: address,
        fee_amount: u64,
        recipient: address,
    }

    struct MarketInfo has copy, store {
        is_enabled: bool,
        accrual_enabled: bool,
        collateral_token: address,
        accumulated_fee_per_share_x9: u64,
        total_outstanding_shares: u64,
        undistributed_fees: u64,
    }

    struct MarketRegistered has drop, store {
        market: address,
        collateral_token: address,
        accrual_enabled: bool,
    }

    struct UserFeeState has copy, store {
        last_fee_index_x9: u64,
        accrued_fees: u64,
        user_shares: u64,
    }

    struct UserFeesSettled has drop, store {
        market: address,
        user: address,
        fee_amount: u64,
        user_shares: u64,
    }

    struct UserTokenKey has copy, drop {
        market: address,
        user: address,
    }

    public(friend) fun before_burn(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun before_mint(
        arg0: address,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public fun claim_internal(
        arg0: &signer,
        arg1: address,
        arg2: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_market_info(
        arg0: address
    ): hypemarket_core::fee_handler::MarketInfo {
        abort 0
    }

    #[view]
    public fun get_user_fee_state(
        arg0: address,
        arg1: address
    ): hypemarket_core::fee_handler::UserFeeState {
        abort 0
    }

    #[view]
    public fun get_vault_address(): address {
        abort 0
    }

    public(friend) fun on_fee_received(
        arg0: address,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun preview_claimable(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    public(friend) fun register_market(
        arg0: address,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }
}
