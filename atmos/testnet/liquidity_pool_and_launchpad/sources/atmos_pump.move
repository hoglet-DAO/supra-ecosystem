/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_pump`.
/// Signatures only; all function bodies abort.
module atmos::atmos_pump {

    struct BoostConfig has copy, drop, store {
        token_curve_address: address,
        boost_value: u64,
        expiration_time: u64,
        is_removed: bool,
    }

    struct BoostStore has key {
        boost_store: supra_framework::smart_vector::SmartVector<atmos::atmos_pump::BoostConfig>,
        idx_expired: u64,
    }

    struct ConfigChanged has drop, store {
        old_platform_fee: u8,
        new_platform_fee: u8,
        old_graduated_fee: u64,
        new_graduated_fee: u64,
        old_initial_virtual_supra_reserves: u64,
        new_initial_virtual_supra_reserves: u64,
        old_initial_virtual_token_reserves: u64,
        new_initial_virtual_token_reserves: u64,
        old_remain_token_reserves: u64,
        new_remain_token_reserves: u64,
        old_token_decimals: u8,
        new_token_decimals: u8,
        ts: u64,
    }

    struct ConfigurationStore has key {
        configurations: vector<atmos::atmos_pump::PoolConfiguration>,
    }

    struct Created has drop, store {
        name: std::string::String,
        symbol: std::string::String,
        uri: std::string::String,
        description: std::string::String,
        twitter: std::string::String,
        telegram: std::string::String,
        website: std::string::String,
        token_address: std::string::String,
        bonding_curve: address,
        created_by: address,
        virtual_supra_reserves: u64,
        virtual_token_reserves: u64,
        updated_price: u64,
        graduation_mcap: u64,
        initial_mcap: u64,
        boost: u64,
        ts: u64,
    }

    struct KingOfSpaceConfig has store, key {
        current_king_of_space: std::string::String,
        kos_map: supra_framework::smart_table::SmartTable<std::string::String, bool>,
        half_kos_map: supra_framework::smart_table::SmartTable<std::string::String, bool>,
    }

    struct ManagedFungibleAsset has key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct PLACEHOLDER has key {
        dummy_field: bool,
    }

    struct Pool has key {
        creator: address,
        token: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        token_address: std::string::String,
        real_supra_reserves: u64,
        real_token_reserves: u64,
        virtual_token_reserves: u64,
        virtual_supra_reserves: u64,
        remain_token_reserves: u64,
        is_completed: bool,
        boost: u64,
        volume: u64,
        configuration_idx: u64,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct PoolCompleted has drop, store {
        pool_address: address,
        token_address: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        lp: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        ts: u64,
    }

    struct PoolConfiguration has store, key {
        platform_fee: u8,
        graduated_fee: u64,
        initial_virtual_supra_reserves: u64,
        initial_virtual_token_reserves: u64,
        remain_token_reserves: u64,
        token_decimals: u8,
    }

    struct TokenBoostEvent has drop, store {
        token_curve_address: address,
        old_boost_value: u64,
        new_boost_value: u64,
        expiration_time: u64,
    }

    struct TokenBoostMutationEvent has drop, store {
        token_curve_address: address,
        old_boost_value: u64,
        new_boost_value: u64,
        expiration_time: u64,
        is_expired: bool,
    }

    struct TokenDetailsResponse has key {
        token_address: std::string::String,
        name: std::string::String,
        symbol: std::string::String,
        boost: u64,
        price: u64,
        is_completed: bool,
        is_crowned: bool,
        volume_supra: u64,
        current_mcap: u64,
        graduation_mcap: u64,
        king_of_space_mcap: u64,
        holders: u64,
    }

    struct Traded has drop, store {
        is_buy: bool,
        user: address,
        token_address: std::string::String,
        supra_amount: u64,
        token_amount: u64,
        virtual_supra_reserves: u64,
        virtual_token_reserves: u64,
        updated_price: u64,
        current_mcap: u64,
        ts: u64,
    }

    public entry fun boost_token(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun burn_pool_tokens(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun buy<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: address
    ) {
        abort 0
    }

    public entry fun create_fa(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: std::string::String,
        arg4: std::string::String,
        arg5: std::string::String,
        arg6: std::string::String,
        arg7: std::string::String,
        arg8: u64,
        arg9: u64,
        arg10: u64
    ) {
        abort 0
    }

    public entry fun expire_boosts(
        arg0: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_burn_distribution_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, std::option::Option<u64>, std::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_configuration(
        arg0: address
    ): (u8, u64, u64, u64, u64, u8) {
        abort 0
    }

    #[view]
    public fun get_holder_distribution(
        arg0: address
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    #[view]
    public fun get_holder_distribution_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, std::option::Option<u64>, std::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun get_king_of_space(): std::string::String {
        abort 0
    }

    #[view]
    public fun get_pool(
        arg0: address
    ): (u64, u64, u64, u64, u64, bool) {
        abort 0
    }

    #[view]
    public fun get_pool_address_fa(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_details(
        arg0: address
    ): atmos::atmos_pump::TokenDetailsResponse {
        abort 0
    }

    #[view]
    public fun get_token_details_multi(
        arg0: vector<address>
    ): vector<atmos::atmos_pump::TokenDetailsResponse> {
        abort 0
    }

    #[view]
    public fun get_total_burned(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_balance(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_balances(
        arg0: address
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    #[view]
    public fun get_user_balances_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, std::option::Option<u64>, std::option::Option<u64>) {
        abort 0
    }

    public entry fun sell<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: bool,
        arg5: address
    ) {
        abort 0
    }

    #[view]
    public fun simulate_buy(
        arg0: address,
        arg1: u64
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun simulate_initial_buy(
        arg0: u64,
        arg1: u64
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun simulate_sell(
        arg0: address,
        arg1: u64
    ): (u64, u64, u64) {
        abort 0
    }

    public entry fun update_config(
        arg0: &signer,
        arg1: u8,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u8,
        arg7: u64
    ) {
        abort 0
    }

}
