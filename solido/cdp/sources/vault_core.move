// SPDX-License-Identifier: MIT
// Solido Protocol (Grow / bCASH) - Interface for vault_core at 0x9176...3637
module SOLIDO::vault_core {
    use std::signer;
    use std::vector;
    use std::string::String;
    use std::option::Option;
    use aptos_std::type_info::TypeInfo;
    use aptos_std::table::Table;
    use supra_framework::object::Object;
    use supra_framework::fungible_asset::{Metadata, FungibleAsset};
    use supra_framework::coin::{Coin, MintCapability, BurnCapability, FreezeCapability};
    use supra_framework::account;

    struct AssetsSyncedEvent has drop, store {
        old_total: u64,
        new_total: u64,
        difference: u64,
    }

    struct DelayedWithdrawalCapability has key {
        cap: supra_framework::account::SignerCapability,
    }

    struct DepositEvent has drop, store {
        depositor: address,
        receiver: address,
        assets: u64,
        shares: u64,
        timestamp: u64,
        block_height: u64,
    }

    struct DepositEventV2 has drop, store {
        depositor: address,
        receiver: address,
        assets: u64,
        shares: u64,
        metadata_addr: address,
        is_fa_deposit: bool,
        timestamp: u64,
        block_height: u64,
    }

    struct FeeRecipientUpdatedEvent has drop, store {
        old_recipient: address,
        new_recipient: address,
    }

    struct FreezeCapabilityStore has key {
        cap: supra_framework::coin::FreezeCapability<SOLIDO::vault_core::VaultShare>,
    }

    struct FundManagerInfo has key {
        fund_manager: address,
    }

    struct FundManagerUpdatedEvent has drop, store {
        old_manager: address,
        new_manager: address,
    }

    struct InitializeEvent has drop, store {
        vault_address: address,
        asset_type: aptos_std::type_info::TypeInfo,
        name: std::string::String,
        symbol: std::string::String,
    }

    struct MinWithdrawalAmountUpdatedEvent has drop, store {
        old_amount: u64,
        new_amount: u64,
    }

    struct PausedEvent has drop, store {
        dummy_field: bool,
    }

    struct PerformanceFeeUpdatedEvent has drop, store {
        old_fee: u64,
        new_fee: u64,
    }

    struct ShareTokenCapability has key {
        mint_cap: supra_framework::coin::MintCapability<SOLIDO::vault_core::VaultShare>,
        burn_cap: supra_framework::coin::BurnCapability<SOLIDO::vault_core::VaultShare>,
    }

    struct TvlLimitUpdatedEvent has drop, store {
        old_limit: u64,
        new_limit: u64,
    }

    struct UnpausedEvent has drop, store {
        dummy_field: bool,
    }

    struct UserWithdrawRequests has key, store {
        requests: aptos_std::table::Table<u64, SOLIDO::vault_core::WithdrawRequest>,
        request_ids: vector<u64>,
        next_request_id: u64,
        total_pending_assets: u64,
    }

    struct VaultAssetsConvertedToFAEvent has drop, store {
        vault_coin_balance: u64,
        vault_fa_balance: u64,
        delayed_coin_balance: u64,
        delayed_fa_balance: u64,
        timestamp: u64,
    }

    struct VaultCapability has key {
        cap: supra_framework::account::SignerCapability,
    }

    struct VaultInfo has key {
        name: std::string::String,
        symbol: std::string::String,
        decimals: u8,
        total_assets: u64,
        total_shares: u64,
        paused: bool,
        withdraw_requests: aptos_std::table::Table<address, SOLIDO::vault_core::UserWithdrawRequests>,
        tvl_limit: u64,
        performance_fee: u64,
        withdraw_delay: u64,
        asset_type: aptos_std::type_info::TypeInfo,
        fee_recipient: address,
        withdrawal_fee: u64,
        min_withdrawal_amount: u64,
    }

    struct VaultInfoFA has key, store {
        fa_metadata_addr: address,
        assets_stored_as_fa: bool,
    }

    struct VaultShare has key {
        dummy_field: bool,
    }

    struct WithdrawDelayUpdatedEvent has drop, store {
        old_delay: u64,
        new_delay: u64,
    }

    struct WithdrawEvent has drop, store {
        withdrawer: address,
        receiver: address,
        owner: address,
        assets: u64,
        shares: u64,
        timestamp: u64,
        block_height: u64,
    }

    struct WithdrawEventV2 has drop, store {
        withdrawer: address,
        receiver: address,
        owner: address,
        assets: u64,
        shares: u64,
        metadata_addr: address,
        is_fa_withdrawal: bool,
        timestamp: u64,
        block_height: u64,
    }

    struct WithdrawRequest has drop, store {
        assets: u64,
        request_time: u64,
        processed: bool,
        request_id: u64,
        delay_at_request: u64,
    }

    struct WithdrawRequestEvent has drop, store {
        user: address,
        assets: u64,
        request_time: u64,
        timestamp: u64,
        block_height: u64,
    }

    struct WithdrawalFeeCollectedEvent has drop, store {
        user: address,
        fee_amount: u64,
        withdrawal_amount: u64,
        fee_recipient: address,
    }

    struct WithdrawalFeeUpdatedEvent has drop, store {
        old_fee: u64,
        new_fee: u64,
    }

    struct YieldGeneratedEvent has drop, store {
        yield_amount: u64,
        fee_amount: u64,
        remaining_yield: u64,
        fee_recipient: address,
    }

    public entry fun admin_seize_and_burn(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun admin_set_coin_frozen(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun admin_set_coin_frozen_batch(arg0: &signer, arg1: vector<address>, arg2: bool) {
        abort 0
    }

    public entry fun admin_set_frozen(arg0: &signer, arg1: address, arg2: bool) {
        abort 0
    }

    public entry fun admin_set_frozen_batch(arg0: &signer, arg1: vector<address>, arg2: bool) {
        abort 0
    }

    public entry fun claim_withdrawal<T0>(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun claim_withdrawal_fa(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

    public entry fun claim_withdrawal_fa_with_coin<T0>(arg0: &signer, arg1: address) {
        abort 0
    }

    #[view]
    public fun convert_to_assets<T0>(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun convert_to_shares<T0>(arg0: u64): u64 {
        abort 0
    }

    public entry fun convert_vault_assets_to_fa<T0>(arg0: &signer) {
        abort 0
    }

    public entry fun deposit<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun deposit_fa(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun deposit_fa_for(arg0: &signer, arg1: address, arg2: u64, arg3: address) {
        abort 0
    }

    public entry fun deposit_fa_with_coin<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun deposit_fa_with_coin_for<T0>(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun deposit_fa_with_slippage(arg0: &signer, arg1: address, arg2: u64, arg3: u64) {
        abort 0
    }

    public entry fun deposit_for<T0>(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun deposit_with_slippage<T0>(arg0: &signer, arg1: u64, arg2: u64) {
        abort 0
    }

    public entry fun execute_liquidation_only<T0, T1>(arg0: &signer, arg1: address, arg2: address) {
        abort 0
    }

    public entry fun execute_liquidation_only_fa(arg0: &signer, arg1: address, arg2: address, arg3: address) {
        abort 0
    }

    #[view]
    public fun get_all_pending_requests(arg0: address): (vector<u64>, vector<u64>, vector<bool>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_claimable_amount<T0>(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun get_fund_manager(): address {
        abort 0
    }

    #[view]
    public fun get_min_withdrawal_amount(): u64 {
        abort 0
    }

    #[view]
    public fun get_vault_resource_address(): address {
        abort 0
    }

    #[view]
    public fun get_withdrawal_details(arg0: address): (u64, u64, bool) {
        abort 0
    }

    public entry fun harvest<T0, T1>(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun harvest_aggregator<T0, T1, T2, T3, T4, T5, T6, T7, T8, T9, T10, T11, T12, T13, T14, T15, T16, T17, T18, T19, T20, T21, T22, T23, T24, T25, T26, T27, T28, T29, T30, T31>(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun harvest_permissionless<T0, T1>(arg0: address) {
        abort 0
    }

    #[view]
    public fun has_pending_withdrawal(arg0: address): bool {
        abort 0
    }

    public entry fun initialize<T0>(arg0: &signer, arg1: std::string::String, arg2: std::string::String, arg3: u8, arg4: address, arg5: u64) {
        abort 0
    }

    public entry fun initialize_account<T0>(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun is_account_ready<T0>(arg0: address): bool {
        abort 0
    }

    #[view]
    public fun max_deposit<T0>(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun max_mint<T0>(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun max_redeem(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun max_withdraw<T0>(arg0: address): u64 {
        abort 0
    }

    public entry fun pause(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun preview_deposit<T0>(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_deposit_fa(arg0: address, arg1: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_mint<T0>(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_redeem<T0>(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_redeem_fa(arg0: address, arg1: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_withdraw<T0>(arg0: u64): u64 {
        abort 0
    }

    #[view]
    public fun preview_withdraw_fa(arg0: address, arg1: u64): u64 {
        abort 0
    }

    public entry fun redeem<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun redeem_fa(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun redeem_fa_to(arg0: &signer, arg1: address, arg2: u64, arg3: address) {
        abort 0
    }

    public entry fun redeem_fa_with_coin<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun redeem_to<T0>(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun set_fee_recipient(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_fund_manager(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_min_withdrawal_amount(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_performance_fee(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_tvl_limit<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_withdraw_delay(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_withdrawal_fee(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun sync_assets<T0>(arg0: &signer) {
        abort 0
    }

    public entry fun sync_assets_with_fee<T0>(arg0: &signer, arg1: std::option::Option<u64>) {
        abort 0
    }

    #[view]
    public fun total_assets<T0>(): u64 {
        abort 0
    }

    #[view]
    public fun total_shares(): u64 {
        abort 0
    }

    public fun transfer_assets_to_strategy<T0>(arg0: &signer) {
        abort 0
    }

    public entry fun unpause(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun user_cash_fa_balance(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun vault_fa_balance(arg0: address): u64 {
        abort 0
    }

    public entry fun withdraw<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun withdraw_fa(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun withdraw_fa_to(arg0: &signer, arg1: address, arg2: u64, arg3: address) {
        abort 0
    }

    public entry fun withdraw_fa_with_coin<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun withdraw_to<T0>(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

}
