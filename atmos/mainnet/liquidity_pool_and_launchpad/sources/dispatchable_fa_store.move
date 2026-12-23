/// Interface extracted from Supra mainnet ABI for `0xa4a4a31116e114bf3c4f4728914e6b43db73279a4421b0768993e07248fe2234::dispatchable_fa_store`.
/// Signatures only; all function bodies abort.
module atmos_swap::dispatchable_fa_store {

    struct BurnLegder has key {
        burn_amount_by_address: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
        total_burned_by_token: supra_framework::smart_table::SmartTable<address, u64>,
    }

    struct DispatchableFAConfig has key {
        withdraw_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
        deposit_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
        derived_balance_function: supra_framework::option::Option<supra_framework::function_info::FunctionInfo>,
    }

    struct HolderDistribution has key {
        distributions: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
    }

    struct ManagedFungibleAsset has key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct UserBalances has key {
        balances: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<address, u64>>,
    }

    public(friend) fun burn_coin(
        arg0: address,
        arg1: &supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    public(friend) fun create_fa(
        arg0: supra_framework::string::String,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: vector<u8>,
        arg5: u8,
        arg6: u128,
        arg7: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun get_holder_distribution(
        arg0: address
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    public(friend) fun get_holder_distribution_paginated(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, supra_framework::option::Option<u64>, supra_framework::option::Option<u64>) {
        abort 0
    }

    public(friend) fun get_num_holders(
        arg0: address
    ): u64 {
        abort 0
    }

    public(friend) fun get_token_burned_by_address_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, supra_framework::option::Option<u64>, supra_framework::option::Option<u64>) {
        abort 0
    }

    public(friend) fun get_total_burned(
        arg0: address
    ): u64 {
        abort 0
    }

    public(friend) fun get_user_balance(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    public(friend) fun get_user_balances(
        arg0: address
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    public(friend) fun get_user_balances_paged(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (supra_framework::simple_map::SimpleMap<address, u64>, supra_framework::option::Option<u64>, supra_framework::option::Option<u64>) {
        abort 0
    }

    public fun on_deposit<T0: key>(
        arg0: supra_framework::object::Object<T0>,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: &supra_framework::fungible_asset::TransferRef
    ) {
        abort 0
    }

    public fun on_withdraw<T0: key>(
        arg0: supra_framework::object::Object<T0>,
        arg1: u64,
        arg2: &supra_framework::fungible_asset::TransferRef
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun update_holder_balance(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public(friend) fun update_user_balance(
        arg0: address,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }
}
