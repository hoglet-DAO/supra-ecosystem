/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::premarket`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::premarket {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct Claimed has drop, store {
        coin: address,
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

    struct Conversion has copy, drop, store {
        token: address,
        rate: u128,
        escrowed: u64,
        closes_at: u64,
    }

    struct ConversionClosed has drop, store {
        coin: address,
        returned: u64,
    }

    struct ConversionOpened has drop, store {
        coin: address,
        token: address,
        rate: u128,
        amount: u64,
        closes_at: u64,
    }

    struct Converted has drop, store {
        coin: address,
        holder: address,
        coin_amount: u64,
        token_amount: u64,
    }

    struct CreatorApproved has drop, store {
        creator: address,
        approved: bool,
    }

    struct CurveCompleted has drop, store {
        coin: address,
        raised: u64,
    }

    struct FeeRecipientSet has drop, store {
        recipient: address,
    }

    struct Graduated has drop, store {
        coin: address,
        pool: address,
        position: address,
        supra_to_pool: u64,
        coins_to_pool: u64,
        coins_burned: u64,
        graduation_fee: u64,
        unlock_time: u64,
    }

    struct Market has store {
        creator: address,
        state: u8,
        kind: u8,
        name: std::string::String,
        symbol: std::string::String,
        terms_uri: std::string::String,
        created_at: u64,
        cfg: hellotrade::premarket::Config,
        virtual_coins: u128,
        curve_supply: u64,
        real_supra: u64,
        sold: u64,
        scout_code: vector<u8>,
        pool: address,
        position: address,
        graduated_at: u64,
        balances: supra_framework::smart_table::SmartTable<address, u64>,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct MarketCreated has drop, store {
        coin: address,
        creator: address,
        kind: u8,
        name: std::string::String,
        symbol: std::string::String,
        terms_uri: std::string::String,
        target: u64,
        curve_supply: u64,
    }

    struct MarketPoolFeeSet has drop, store {
        coin: address,
        fee: u64,
    }

    struct PreMarket has key {
        admin: address,
        pending_admin: address,
        extend_ref: supra_framework::object::ExtendRef,
        quote: address,
        config: hellotrade::premarket::Config,
        fee_recipient: address,
        protocol_fees: u64,
        creator_fees: supra_framework::smart_table::SmartTable<address, u64>,
        creators: supra_framework::smart_table::SmartTable<address, bool>,
        markets: supra_framework::smart_table::SmartTable<address, hellotrade::premarket::Market>,
        conversions: supra_framework::smart_table::SmartTable<address, hellotrade::premarket::Conversion>,
        all: supra_framework::smart_vector::SmartVector<address>,
        nonce: u64,
    }

    struct Trade has drop, store {
        coin: address,
        trader: address,
        is_buy: bool,
        supra_amount: u64,
        coin_amount: u64,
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

    public entry fun close_conversion(arg0: address) {
        abort 0
    }

    #[view]
    public fun coins(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    #[view]
    public fun conversion(arg0: address): (address, u128, u64, u64) {
        abort 0
    }

    public entry fun convert(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun create_market(arg0: &signer, arg1: std::string::String, arg2: std::string::String, arg3: u8, arg4: std::string::String, arg5: vector<u8>, arg6: u64, arg7: u64, arg8: u64) {
        abort 0
    }

    #[view]
    public fun creator_fees(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun curve_reserves(arg0: address): (u64, u128) {
        abort 0
    }

    public entry fun fund_conversion(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun graduate(arg0: address) {
        abort 0
    }

    #[view]
    public fun is_creator(arg0: address): bool {
        abort 0
    }

    #[view]
    public fun market(arg0: address): (address, u8, u8, std::string::String, std::string::String, std::string::String, u64, u64, u64, u64, address, address, u64) {
        abort 0
    }

    #[view]
    public fun market_count(): u64 {
        abort 0
    }

    #[view]
    public fun market_params(arg0: address): (u64, u128, u64, u64, u64, u64, u64) {
        abort 0
    }

    public entry fun open_conversion(arg0: &signer, arg1: address, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg3: u128, arg4: u64, arg5: u64) {
        abort 0
    }

    #[view]
    public fun premarket_address(): address {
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

    public entry fun set_creator(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun set_fee_recipient(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_market_pool_fee(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    #[view]
    public fun settings(): (u64, u64, u64, u64, u64, u64, u64, u64, u64, u64, address) {
        abort 0
    }

    public entry fun withdraw_protocol_fees() {
        abort 0
    }

}
