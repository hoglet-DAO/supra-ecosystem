/// Interface extracted from Supra mainnet ABI for `0x83e6ebf0e08121734b117daf65677c77185e151114364f7c53bc2366f2c64a12::leomarket`.
/// Signatures only (not original source); all function bodies abort.
module leoex::leomarket {

    struct HolderInfo has store {
        yes_balance: u64,
        no_balance: u64,
    }

    struct HoldingsIndex has key {
        holders: supra_framework::table::Table<u64, supra_framework::table::Table<address, leoex::leomarket::HolderInfo>>,
        holder_index: supra_framework::table::Table<u64, supra_framework::table::Table<u64, address>>,
        holder_count: supra_framework::table::Table<u64, u64>,
    }

    struct Market has store, key {
        id: u64,
        admin: address,
        question: supra_framework::string::String,
        category: supra_framework::string::String,
        yes_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        no_token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        vault_address: address,
        vault_signer_cap: supra_framework::account::SignerCapability,
        yes_supply: u128,
        no_supply: u128,
        collateral_pool: u128,
        volume: u128,
        fee_bps: u64,
        b: u128,
        status: u64,
        created_at: u64,
        deadline: u64,
        resolution_fee_taken: bool,
        total_yes_at_resolution: u128,
        total_no_at_resolution: u128,
        winning_pool_at_resolution: u128,
        token_refs: leoex::leomarket::TokenRefs,
    }

    struct MarketCreated has drop, store {
        id: u64,
        q: supra_framework::string::String,
    }

    struct MarketResolved has drop, store {
        id: u64,
        yes_wins: bool,
    }

    struct Message has store {
        author: address,
        market_id: u64,
        content: supra_framework::string::String,
        timestamp: u64,
    }

    struct MessageBoard has key {
        messages: supra_framework::table::Table<u64, leoex::leomarket::Message>,
        message_count: u64,
        market_msg_index: supra_framework::table::Table<u64, supra_framework::table::Table<u64, u64>>,
        market_msg_count: supra_framework::table::Table<u64, u64>,
    }

    struct Registry has key {
        market_addresses: supra_framework::table::Table<u64, address>,
        next_market_id: u64,
        signer_cap: supra_framework::account::SignerCapability,
        admin: address,
    }

    struct RegistryInit has drop, store {
        registry: address,
    }

    struct TokenRefs has store {
        yes_mint: supra_framework::fungible_asset::MintRef,
        yes_burn: supra_framework::fungible_asset::BurnRef,
        yes_transfer: supra_framework::fungible_asset::TransferRef,
        no_mint: supra_framework::fungible_asset::MintRef,
        no_burn: supra_framework::fungible_asset::BurnRef,
        no_transfer: supra_framework::fungible_asset::TransferRef,
    }

    struct TradeEvent has drop, store {
        id: u64,
        question: supra_framework::string::String,
        trader: address,
        is_buy: bool,
        is_yes: bool,
        amount: u64,
        amount_out: u64,
    }

    struct WinningsClaimed has drop, store {
        id: u64,
        user: address,
        amount: u64,
    }

    public entry fun buy(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_buy_rate(
        arg0: address,
        arg1: u64,
        arg2: bool,
        arg3: u64
    ): (u128, u64, u128) {
        abort 0
    }

    #[view]
    public fun get_market_info(
        arg0: address,
        arg1: u64
    ): (supra_framework::string::String, supra_framework::string::String, u128, u128, u128, u128, u128, u64) {
        abort 0
    }

    #[view]
    public fun get_market_status(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_markets_data(
        arg0: address,
        arg1: u64,
        arg2: u64
    ): (vector<u64>, vector<supra_framework::string::String>, vector<supra_framework::string::String>, vector<u128>, vector<u128>, vector<u128>, vector<u128>, vector<u64>, vector<u64>, vector<address>, vector<address>) {
        abort 0
    }

    #[view]
    public fun get_messages(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (vector<u64>, vector<address>, vector<supra_framework::string::String>, vector<u64>, u64) {
        abort 0
    }

    #[view]
    public fun get_next_marketid(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_no_distribution(
        arg0: address,
        arg1: u64
    ): (vector<address>, vector<u64>, u64) {
        abort 0
    }

    #[view]
    public fun get_prices(
        arg0: address,
        arg1: u64
    ): (u128, u128) {
        abort 0
    }

    #[view]
    public fun get_resolution_info(
        arg0: address,
        arg1: u64
    ): (u128, u128, u128, u128, u64) {
        abort 0
    }

    #[view]
    public fun get_sell_rate(
        arg0: address,
        arg1: u64,
        arg2: bool,
        arg3: u64
    ): (u128, u128, u128) {
        abort 0
    }

    #[view]
    public fun get_vault_address(
        arg0: address,
        arg1: u64
    ): address {
        abort 0
    }

    #[view]
    public fun get_vault_balance(
        arg0: address,
        arg1: u64
    ): u128 {
        abort 0
    }

    #[view]
    public fun get_yes_distribution(
        arg0: address,
        arg1: u64
    ): (vector<address>, vector<u64>, u64) {
        abort 0
    }

    public entry fun init_registry(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun init_updates(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun post_message(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun resolve(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun sell(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }
}
