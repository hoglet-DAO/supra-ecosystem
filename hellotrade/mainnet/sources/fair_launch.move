/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::fair_launch`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::fair_launch {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct Claimed has drop, store {
        token: address,
        holder: address,
        amount: u64,
    }

    struct Config has copy, drop, store {
        target: u64,
        virtual_supra: u64,
        curve_bps: u64,
        trade_fee_bps: u64,
        creator_share_bps: u64,
        graduation_fee_bps: u64,
        pool_fee: u64,
        lock_duration: u64,
        create_fee: u64,
    }

    struct ConfigChanged has drop, store {
        target: u64,
        virtual_supra: u64,
        curve_bps: u64,
        trade_fee_bps: u64,
        creator_share_bps: u64,
        graduation_fee_bps: u64,
        pool_fee: u64,
        create_fee: u64,
    }

    struct Created has drop, store {
        token: address,
        creator: address,
        name: std::string::String,
        symbol: std::string::String,
        buy_tax_bps: u64,
        sell_tax_bps: u64,
        target: u64,
    }

    struct CurveCompleted has drop, store {
        token: address,
        raised: u64,
    }

    struct CurveFeeSplit has drop, store {
        token: address,
        fee: u64,
        to_creator: u64,
        scout: address,
        to_scout: u64,
        to_lp_reward: u64,
        to_treasury: u64,
    }

    struct FairLaunch has key {
        admin: address,
        pending_admin: address,
        extend_ref: supra_framework::object::ExtendRef,
        quote: address,
        config: hellotrade::fair_launch::Config,
        fee_recipient: address,
        protocol_fees: u64,
        creator_fees: supra_framework::smart_table::SmartTable<address, u64>,
        lp_reward_recipient: address,
        lp_reward_bps: u64,
        lp_reward_fees: u64,
        launches: supra_framework::smart_table::SmartTable<address, hellotrade::fair_launch::Launch>,
        all: supra_framework::smart_vector::SmartVector<address>,
        nonce: u64,
    }

    struct FeeRecipientSet has drop, store {
        recipient: address,
    }

    struct Graduated has drop, store {
        token: address,
        pool: address,
        position: address,
        supra_to_pool: u64,
        tokens_to_pool: u64,
        tokens_burned: u64,
        graduation_fee: u64,
        unlock_time: u64,
    }

    struct Launch has store {
        creator: address,
        state: u8,
        created_at: u64,
        graduated_at: u64,
        cfg: hellotrade::fair_launch::Config,
        plan: hellotrade::fair_launch::TaxPlan,
        virtual_tokens: u128,
        curve_supply: u64,
        real_supra: u64,
        sold: u64,
        scout_code: vector<u8>,
        pool: address,
        position: address,
        balances: supra_framework::smart_table::SmartTable<address, u64>,
        burn_ref: supra_framework::fungible_asset::BurnRef,
        tax_burn_ref: std::option::Option<supra_framework::fungible_asset::BurnRef>,
    }

    struct LpRewardSet has drop, store {
        recipient: address,
        bps: u64,
    }

    struct TaxPlan has copy, drop, store {
        buy_bps: u64,
        sell_bps: u64,
        holders_bps: u64,
        creator_bps: u64,
        burn_bps: u64,
        tax_wallet: address,
        guard_duration: u64,
        max_buy_bps: u64,
        max_wallet_bps: u64,
        cooldown: u64,
    }

    struct Trade has drop, store {
        token: address,
        trader: address,
        is_buy: bool,
        supra_amount: u64,
        token_amount: u64,
        fee: u64,
        real_supra: u64,
        sold: u64,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun balance_of(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun buy(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun claim(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun claim_creator_fees(arg0: &signer) {
        abort 0
    }

    public entry fun claim_for(arg0: address, arg1: address) {
        abort 0
    }

    #[view]
    public fun count(): u64 {
        abort 0
    }

    public entry fun create(arg0: &signer, arg1: std::string::String, arg2: std::string::String, arg3: std::string::String, arg4: std::string::String, arg5: vector<u64>, arg6: address, arg7: vector<u64>, arg8: vector<u8>, arg9: u64, arg10: u64, arg11: u64) {
        abort 0
    }

    #[view]
    public fun creator_fees(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun fair_address(): address {
        abort 0
    }

    public entry fun graduate(arg0: address) {
        abort 0
    }

    #[view]
    public fun launch(arg0: address): (address, u8, u64, u64, u64, u64, u64, u64, address, address) {
        abort 0
    }

    #[view]
    public fun lp_reward(): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun quote_buy(arg0: address, arg1: u64): (u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun quote_sell(arg0: address, arg1: u64): (u64, u64) {
        abort 0
    }

    public entry fun sell(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_config(arg0: &signer, arg1: u64, arg2: u64, arg3: u64, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: u64) {
        abort 0
    }

    public entry fun set_fee_recipient(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_lp_reward(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    #[view]
    public fun settings(): (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, address) {
        abort 0
    }

    #[view]
    public fun tax_plan(arg0: address): (u64, u64, u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun tokens(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    public entry fun withdraw_lp_reward() {
        abort 0
    }

    public entry fun withdraw_protocol_fees() {
        abort 0
    }

}
