/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::house_lp`.
/// Signatures only; all function bodies abort.
module dexlyn::house_lp {

    struct DXLP<phantom T0> {
        dummy_field: bool,
    }

    struct DepositEvent has drop, store {
        asset_type: supra_framework::type_info::TypeInfo,
        user: address,
        deposit_amount: u64,
        mint_amount: u64,
        deposit_fee: u64,
        timestamp: u64,
        vault_balance: u64,
        lp_supply: u64,
        id: u64,
    }

    struct EventIndexes has key {
        deposit_index: u64,
        redeem_index: u64,
        fee_index: u64,
        redeem_cancel_index: u64,
    }

    struct FeeEvent has drop, store {
        fee_type: u64,
        asset_type: supra_framework::type_info::TypeInfo,
        amount: u64,
        amount_sign: bool,
        timestamp: u64,
        vault_balance: u64,
        lp_supply: u64,
        id: u64,
    }

    struct HouseLP<phantom T0> has key {
        deposit_fee: u64,
        withdraw_fee: u64,
        highest_price: u64,
    }

    struct HouseLPConfig<phantom T0> has key {
        mint_capability: supra_framework::coin::MintCapability<dexlyn::house_lp::DXLP<T0>>,
        burn_capability: supra_framework::coin::BurnCapability<dexlyn::house_lp::DXLP<T0>>,
        freeze_capability: supra_framework::coin::FreezeCapability<dexlyn::house_lp::DXLP<T0>>,
        withdraw_division: u64,
        minimum_deposit: u64,
        soft_break: u64,
        hard_break: u64,
    }

    struct HouseLPDecimalInfo<phantom T0> has key {
        asset_decimals: u8,
        lp_decimals: u8,
    }

    struct LPTokenFeesResource has key {
        signer_cap: supra_framework::account::SignerCapability,
    }

    struct RedeemCancelEvent has drop, store {
        user: address,
        return_amount: u64,
        initial_amount: u64,
        started_at_sec: u64,
        timestamp: u64,
        vault_balance: u64,
        lp_supply: u64,
        id: u64,
    }

    struct RedeemCancelEventV2 has drop, store {
        user: address,
        asset_type: supra_framework::type_info::TypeInfo,
        return_amount: u64,
        initial_amount: u64,
        started_at_sec: u64,
        timestamp: u64,
        vault_balance: u64,
        lp_supply: u64,
        id: u64,
    }

    struct RedeemEvent has drop, store {
        user: address,
        asset_type: supra_framework::type_info::TypeInfo,
        burn_amount: u64,
        withdraw_amount: u64,
        redeem_amount_left: u64,
        withdraw_fee: u64,
        started_at_sec: u64,
        timestamp: u64,
        vault_balance: u64,
        lp_supply: u64,
        id: u64,
    }

    struct RedeemPlan<phantom T0> has key {
        dxlp: supra_framework::coin::Coin<dexlyn::house_lp::DXLP<T0>>,
        started_at: u64,
        redeem_count: u64,
        initial_amount: u64,
        withdraw_amount: u64,
    }

    public fun calculate_power(
        arg0: u128,
        arg1: u8
    ): u256 {
        abort 0
    }

    public fun cancel_redeem_plan<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun check_hard_break_exceeded<T0>(): bool {
        abort 0
    }

    public fun check_soft_break_exceeded<T0>(): bool {
        abort 0
    }

    public fun deposit<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun deposit_without_mint<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun drop_redeem_plan<T0>(
        arg0: dexlyn::house_lp::RedeemPlan<T0>
    ) {
        abort 0
    }

    #[view]
    public fun get_asset_lp_decimals<T0>(): (u8, u8) {
        abort 0
    }

    #[view]
    public fun get_dxlp_price<T0>(): (u64, u8, u64) {
        abort 0
    }

    public fun migrate<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public(friend) fun pnl_deposit_to_lp<T0>(
        arg0: supra_framework::coin::Coin<T0>
    ) {
        abort 0
    }

    public(friend) fun pnl_withdraw_from_lp<T0>(
        arg0: u64
    ): supra_framework::coin::Coin<T0> {
        abort 0
    }

    public fun redeem<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public(friend) fun redeem_and_get_return_amount<T0>(
        arg0: &signer
    ): u64 {
        abort 0
    }

    public fun register<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public fun register_redeem_plan<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_deposit_fee<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_hard_break<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_minimum_deposit<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_soft_break<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_withdraw_division<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun set_house_lp_withdraw_fee<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
