/// Interface extracted from Supra mainnet ABI for `0x8f7d16ade319b0fce368ca6cdb98589c4527ce7f5b51e544a9e68e719934458b::hyper_coin`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge::hyper_coin {

    struct AdminAdded has drop, store {
        admin: address,
    }

    struct AdminRemoved has drop, store {
        admin: address,
    }

    struct CoinCapability has key {
        burn_cap: supra_framework::coin::BurnCapability<dexlyn_bridge::hyper_coin::DexlynUSDC>,
        freeze_cap: supra_framework::coin::FreezeCapability<dexlyn_bridge::hyper_coin::DexlynUSDC>,
        mint_cap: supra_framework::coin::MintCapability<dexlyn_bridge::hyper_coin::DexlynUSDC>,
    }

    struct DexlynUSDC {
        dummy_field: bool,
    }

    struct IntegratorAdded has drop, store {
        integrator: address,
    }

    struct IntegratorRemove has drop, store {
        integrator: address,
        pending_fees: u64,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct ReceivedTransferRemote has drop, store {
        origin: u32,
        receipient: address,
        amount: u64,
        amount_of_gas_token: u64,
    }

    struct SecondState has key {
        fee_signer_cap: supra_framework::account::SignerCapability,
        integrator_fees: supra_framework::smart_table::SmartTable<address, u64>,
        user_limits: supra_framework::table::Table<address, dexlyn_bridge::hyper_coin::UserLimit>,
        max_bridge_amount_per_user: u64,
        duration_limit_per_user: u64,
        token_max_supply: u128,
        token_bridge_back: u128,
        total_platform_fees_accumulated: u64,
        seziure_integrator_fees: u64,
        admins: supra_framework::smart_table::SmartTable<address, bool>,
    }

    struct SentTransferRemote has drop, store {
        destination: u32,
        receipient: vector<u8>,
        amount: u64,
    }

    struct SetBeneficiaryEvent has drop, store {
        beneficiary: address,
    }

    struct State has key {
        cap: dexlyn_bridge_core::router::RouterCap<dexlyn_bridge::hyper_coin::DexlynUSDC>,
        destination_decimals: supra_framework::table::Table<u32, u8>,
        received_messages: vector<vector<u8>>,
        signer_cap: supra_framework::account::SignerCapability,
        last_id: vector<u8>,
        destination_gas: supra_framework::table::Table<u32, u256>,
        gas_token_conversion: bool,
        owner_address: address,
        pending_owner_address: address,
        beneficiary: address,
        pause: bool,
    }

    struct UserLimit has copy, drop, store {
        amount_bridged_in_current_duration: u64,
        last_bridged_timestamp: u64,
    }

    struct UserLimitDetails has copy, drop {
        amount_bridged_in_current_duration: u64,
        last_bridged_timestamp: u64,
        remaining_amount_bridged_in_current_duration: u64,
        next_timestamp_window: u64,
    }

    public entry fun accept_ownership(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun add_admins(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun add_integrator(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    #[view]
    public fun both_way_transfer_active(): bool {
        abort 0
    }

    #[view]
    public fun calculate_power(
        arg0: u128,
        arg1: u16
    ): u256 {
        abort 0
    }

    entry fun claim_integrator_fees(
        arg0: &signer
    ) {
        abort 0
    }

    entry fun claim_platform_fees(
        arg0: &signer
    ) {
        abort 0
    }

    entry fun claim_seizure_integrator_fees(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun claim_supra(
        arg0: &signer
    ) {
        abort 0
    }

    entry fun claim_usdc() {
        abort 0
    }

    #[view]
    public fun gas_token_conversion(): bool {
        abort 0
    }

    #[view]
    public fun generate_fee_deposit_account_address(): address {
        abort 0
    }

    #[view]
    public fun generate_token_deposit_account_address(): address {
        abort 0
    }

    #[view]
    public fun get_admin_addresses(): vector<address> {
        abort 0
    }

    #[view]
    public fun get_beneficiary_address(): address {
        abort 0
    }

    #[view]
    public fun get_destination_gas(
        arg0: u32
    ): u256 {
        abort 0
    }

    #[view]
    public fun get_destination_token_decimal(
        arg0: u32
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_duration_limit_per_user(): u64 {
        abort 0
    }

    #[view]
    public fun get_integrators_with_accumulated_fees(): (vector<address>, vector<u64>) {
        abort 0
    }

    #[view]
    public fun get_max_bridge_amount_per_user(): u64 {
        abort 0
    }

    #[view]
    public fun get_owner_address(): address {
        abort 0
    }

    #[view]
    public fun get_pending_owner_address(): address {
        abort 0
    }

    #[view]
    public fun get_seziure_integrator_fees(): u64 {
        abort 0
    }

    #[view]
    public fun get_token_bridge_back(): u128 {
        abort 0
    }

    #[view]
    public fun get_token_max_supply(): u128 {
        abort 0
    }

    #[view]
    public fun get_total_platform_fees_accumulated(): u64 {
        abort 0
    }

    #[view]
    public fun get_user_eigible_amount(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_limit(
        arg0: address
    ): dexlyn_bridge::hyper_coin::UserLimit {
        abort 0
    }

    #[view]
    public fun get_user_limit_v2(
        arg0: address
    ): dexlyn_bridge::hyper_coin::UserLimitDetails {
        abort 0
    }

    public entry fun handle_message(
        arg0: vector<u8>,
        arg1: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun quote_gas_payment(
        arg0: u32
    ): u256 {
        abort 0
    }

    #[view]
    public fun quote_platform_fee(
        arg0: u64
    ): u64 {
        abort 0
    }

    entry fun reinit_module(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun remove_admins(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun remove_integrator(
        arg0: &signer,
        arg1: vector<address>
    ) {
        abort 0
    }

    public entry fun set_beneficiary(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_destination_gas(
        arg0: &signer,
        arg1: u32,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun set_destination_token_decimal(
        arg0: &signer,
        arg1: u32,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun toggle_both_way_bridge(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun toggle_gas_token_conversion(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun transfer_ownership(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun transfer_remote_with_gas(
        arg0: &signer,
        arg1: u32,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    entry fun transfer_remote_with_gas_using_integrator(
        arg0: &signer,
        arg1: u32,
        arg2: vector<u8>,
        arg3: u64,
        arg4: address,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun update_beneficiary(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_duration_limit_per_user(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun update_max_bridge_amount_per_user(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun view_last_id(): vector<u8> {
        abort 0
    }
}
