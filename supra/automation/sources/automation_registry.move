/// Interface extracted from Supra mainnet ABI for `0x1::automation_registry`.
/// Signatures only; all function bodies abort.
module supra_framework::automation_registry {

    struct ActiveAutomationRegistryConfig has key {
        main_config: supra_framework::automation_registry::AutomationRegistryConfig,
        next_epoch_registry_max_gas_cap: u64,
        registration_enabled: bool,
    }

    struct ActiveAutomationRegistryConfigV2 has key {
        main_config: supra_framework::automation_registry::AutomationRegistryConfig,
        next_cycle_registry_max_gas_cap: u64,
        registration_enabled: bool,
        system_task_config: supra_framework::automation_registry::RegistryConfigForSystemTasks,
        next_cycle_sys_registry_max_gas_cap: u64,
        aux_configs: supra_framework::simple_map::SimpleMap<supra_framework::string::String, supra_framework::any::Any>,
    }

    struct ActiveTasks has drop, store {
        task_indexes: vector<u64>,
    }

    struct AuthorizationGranted has drop, store {
        account: address,
    }

    struct AuthorizationRevoked has drop, store {
        account: address,
    }

    struct AutomationCycleDetails has copy, drop, key {
        index: u64,
        state: u8,
        start_time: u64,
        duration_secs: u64,
        transition_state: supra_framework::option::Option<supra_framework::automation_registry::TransitionState>,
    }

    struct AutomationCycleEvent has copy, drop, store {
        cycle_state_info: supra_framework::automation_registry::AutomationCycleInfo,
        old_state: u8,
    }

    struct AutomationCycleInfo has copy, drop, store {
        index: u64,
        state: u8,
        start_time: u64,
        duration_secs: u64,
    }

    struct AutomationEpochInfo has copy, key {
        expected_epoch_duration: u64,
        epoch_interval: u64,
        start_time: u64,
    }

    struct AutomationRefundBookkeeping has copy, key {
        total_deposited_automation_fee: u64,
    }

    struct AutomationRegistry has store, key {
        tasks: supra_framework::enumerable_map::EnumerableMap<u64, supra_framework::automation_registry::AutomationTaskMetaData>,
        current_index: u64,
        gas_committed_for_next_epoch: u64,
        epoch_locked_fees: u64,
        gas_committed_for_this_epoch: u256,
        registry_fee_address: address,
        registry_fee_address_signer_cap: supra_framework::account::SignerCapability,
        epoch_active_task_ids: vector<u64>,
    }

    struct AutomationRegistryConfig has copy, drop, store, key {
        task_duration_cap_in_secs: u64,
        registry_max_gas_cap: u64,
        automation_base_fee_in_quants_per_sec: u64,
        flat_registration_fee_in_quants: u64,
        congestion_threshold_percentage: u8,
        congestion_base_fee_in_quants_per_sec: u64,
        congestion_exponent: u8,
        task_capacity: u16,
    }

    struct AutomationRegistryConfigV2 has copy, drop, store {
        task_duration_cap_in_secs: u64,
        registry_max_gas_cap: u64,
        automation_base_fee_in_quants_per_sec: u64,
        flat_registration_fee_in_quants: u64,
        congestion_threshold_percentage: u8,
        congestion_base_fee_in_quants_per_sec: u64,
        congestion_exponent: u8,
        task_capacity: u16,
        cycle_duration_secs: u64,
        sys_task_duration_cap_in_secs: u64,
        sys_registry_max_gas_cap: u64,
        sys_task_capacity: u16,
    }

    struct AutomationRegistryV2 has store, key {
        main: supra_framework::automation_registry::AutomationRegistry,
        system_tasks_state: supra_framework::automation_registry::RegistryStateForSystemTasks,
    }

    struct AutomationTaskFee has drop {
        task_index: u64,
        owner: address,
        fee: u64,
    }

    struct AutomationTaskFeeMeta has drop {
        task_index: u64,
        owner: address,
        fee: u64,
        automation_fee_cap: u64,
        expiry_time: u64,
        max_gas_amount: u64,
        locked_deposit_fee: u64,
    }

    struct AutomationTaskMetaData has copy, drop, store, key {
        task_index: u64,
        owner: address,
        payload_tx: vector<u8>,
        expiry_time: u64,
        tx_hash: vector<u8>,
        max_gas_amount: u64,
        gas_price_cap: u64,
        automation_fee_cap_for_epoch: u64,
        aux_data: vector<vector<u8>>,
        registration_time: u64,
        state: u8,
        locked_fee_for_next_epoch: u64,
    }

    struct DisabledRegistrationEvent has drop, store {
        dummy_field: bool,
    }

    struct EnabledRegistrationEvent has drop, store {
        dummy_field: bool,
    }

    struct ErrorInconsistentSuspendedState has drop, store {
        dummy_field: bool,
    }

    struct ErrorInsufficientBalanceToRefund has drop, store {
        refund_type: u8,
        task_index: u64,
        owner: address,
        amount: u64,
    }

    struct ErrorTaskDoesNotExist has drop, store {
        task_index: u64,
    }

    struct ErrorTaskDoesNotExistForWithdrawal has drop, store {
        task_index: u64,
    }

    struct ErrorUnlockTaskDepositFee has drop, store {
        task_index: u64,
        total_registered_deposit: u64,
        locked_deposit: u64,
    }

    struct ErrorUnlockTaskEpochFee has drop, store {
        task_index: u64,
        locked_epoch_fees: u64,
        refund: u64,
    }

    struct IntermediateState has drop {
        active_task_ids: vector<u64>,
        gas_committed_for_next_epoch: u64,
        epoch_locked_fees: u64,
    }

    struct IntermediateStateOfCycleChange {
        removed_tasks: vector<u64>,
        gas_committed_for_next_cycle: u64,
        sys_gas_committed_for_next_cycle: u64,
        epoch_locked_fees: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
    }

    struct IntermediateStateOfEpochChange {
        removed_tasks: vector<u64>,
        gas_committed_for_new_epoch: u64,
        gas_committed_for_next_epoch: u64,
        epoch_locked_fees: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
    }

    struct RegistryConfigForSystemTasks has copy, drop, store {
        task_duration_cap_in_secs: u64,
        registry_max_gas_cap: u64,
        task_capacity: u16,
        aux_properties: supra_framework::simple_map::SimpleMap<supra_framework::string::String, u64>,
    }

    struct RegistryFeeWithdraw has drop, store {
        to: address,
        amount: u64,
    }

    struct RegistryStateForSystemTasks has store {
        gas_committed_for_next_cycle: u64,
        gas_committed_for_this_cycle: u64,
        task_ids: vector<u64>,
        authorized_accounts: vector<address>,
    }

    struct RemovedTasks has drop, store {
        task_indexes: vector<u64>,
    }

    struct TaskCancelled has drop, store {
        task_index: u64,
        owner: address,
    }

    struct TaskCancelledCapacitySurpassed has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
        automation_fee_cap: u64,
    }

    struct TaskCancelledCapacitySurpassedV2 has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
        automation_fee_cap: u64,
        registration_hash: vector<u8>,
    }

    struct TaskCancelledInsufficentBalance has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
    }

    struct TaskCancelledInsufficentBalanceV2 has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
        balance: u64,
        registration_hash: vector<u8>,
    }

    struct TaskCancelledV2 has drop, store {
        task_index: u64,
        owner: address,
        registration_hash: vector<u8>,
    }

    struct TaskDepositFeeRefund has drop, store {
        task_index: u64,
        owner: address,
        amount: u64,
    }

    struct TaskEpochFeeWithdraw has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
    }

    struct TaskFeeRefund has drop, store {
        task_index: u64,
        owner: address,
        amount: u64,
    }

    struct TaskRegistrationDepositFeeWithdraw has drop, store {
        task_index: u64,
        owner: address,
        registration_fee: u64,
        locked_deposit_fee: u64,
    }

    struct TaskRegistrationFeeWithdraw has drop, store {
        task_index: u64,
        owner: address,
        fee: u64,
    }

    struct TaskStopped has drop, store {
        task_index: u64,
        deposit_refund: u64,
        epoch_fee_refund: u64,
    }

    struct TaskStoppedV2 has drop, store {
        task_index: u64,
        deposit_refund: u64,
        epoch_fee_refund: u64,
        registration_hash: vector<u8>,
    }

    struct TasksStopped has drop, store {
        tasks: vector<supra_framework::automation_registry::TaskStopped>,
        owner: address,
    }

    struct TasksStoppedV2 has drop, store {
        tasks: vector<supra_framework::automation_registry::TaskStoppedV2>,
        owner: address,
    }

    struct TransitionState has copy, drop, store {
        refund_duration: u64,
        new_cycle_duration: u64,
        automation_fee_per_sec: u64,
        gas_committed_for_new_cycle: u64,
        gas_committed_for_next_cycle: u64,
        sys_gas_committed_for_next_cycle: u64,
        locked_fees: u64,
        expected_tasks_to_be_processed: vector<u64>,
        next_task_index_position: u64,
    }

    #[view]
    public fun calculate_automation_fee_multiplier_for_committed_occupancy(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun calculate_automation_fee_multiplier_for_current_cycle(): u64 {
        abort 0
    }

    public entry fun cancel_system_task(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun cancel_task(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun deconstruct_task_metadata(
        arg0: &supra_framework::automation_registry::AutomationTaskMetaData
    ): (address, vector<u8>, u64, vector<u8>, u64, u64, u64, vector<vector<u8>>, u64, u8, u64) {
        abort 0
    }

    public fun deconstruct_task_metadata_v2(
        arg0: &supra_framework::automation_registry::AutomationTaskMetaData
    ): (u64, address, vector<u8>, u64, vector<u8>, u64, u64, u64, vector<vector<u8>>, u64, u8, u64) {
        abort 0
    }

    public fun disable_registration(
        arg0: &signer
    ) {
        abort 0
    }

    public fun enable_registration(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun estimate_automation_fee(
        arg0: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun estimate_automation_fee_with_committed_occupancy(
        arg0: u64,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_active_task_ids(): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_automation_epoch_info(): supra_framework::automation_registry::AutomationEpochInfo {
        abort 0
    }

    #[view]
    public fun get_automation_registry_config(): supra_framework::automation_registry::AutomationRegistryConfig {
        abort 0
    }

    #[view]
    public fun get_automation_registry_config_for_system_tasks(): supra_framework::automation_registry::RegistryConfigForSystemTasks {
        abort 0
    }

    #[view]
    public fun get_cycle_duration(): u64 {
        abort 0
    }

    #[view]
    public fun get_cycle_info(): supra_framework::automation_registry::AutomationCycleInfo {
        abort 0
    }

    #[view]
    public fun get_epoch_locked_balance(): u64 {
        abort 0
    }

    #[view]
    public fun get_gas_committed_for_current_epoch(): u64 {
        abort 0
    }

    #[view]
    public fun get_gas_committed_for_next_epoch(): u64 {
        abort 0
    }

    #[view]
    public fun get_locked_deposit_balance(): u64 {
        abort 0
    }

    #[view]
    public fun get_next_epoch_registry_max_gas_cap(): u64 {
        abort 0
    }

    #[view]
    public fun get_next_task_index(): u64 {
        abort 0
    }

    #[view]
    public fun get_registry_fee_address(): address {
        abort 0
    }

    #[view]
    public fun get_registry_total_locked_balance(): u64 {
        abort 0
    }

    #[view]
    public fun get_system_gas_committed_for_current_cycle(): u64 {
        abort 0
    }

    #[view]
    public fun get_system_gas_committed_for_next_cycle(): u64 {
        abort 0
    }

    #[view]
    public fun get_system_task_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_system_task_indexes(): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_task_count(): u64 {
        abort 0
    }

    #[view]
    public fun get_task_details(
        arg0: u64
    ): supra_framework::automation_registry::AutomationTaskMetaData {
        abort 0
    }

    #[view]
    public fun get_task_details_bulk(
        arg0: vector<u64>
    ): vector<supra_framework::automation_registry::AutomationTaskMetaData> {
        abort 0
    }

    #[view]
    public fun get_task_ids(): vector<u64> {
        abort 0
    }

    #[view]
    public fun get_task_owner(
        arg0: u64
    ): address {
        abort 0
    }

    public fun grant_authorization(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun has_sender_active_system_task_with_id(
        arg0: address,
        arg1: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun has_sender_active_task_with_id(
        arg0: address,
        arg1: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun has_sender_active_task_with_id_and_type(
        arg0: address,
        arg1: u64,
        arg2: u8
    ): bool {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u8,
        arg7: u64,
        arg8: u8,
        arg9: u16,
        arg10: u64,
        arg11: u64,
        arg12: u16
    ) {
        abort 0
    }

    public fun initialize_refund_bookkeeping_resource(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_authorized_account(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_feature_enabled_and_initialized(): bool {
        abort 0
    }

    #[view]
    public fun is_initialized(): bool {
        abort 0
    }

    public fun is_of_type(
        arg0: &supra_framework::automation_registry::AutomationTaskMetaData,
        arg1: u8
    ): bool {
        abort 0
    }

    #[view]
    public fun is_registration_enabled(): bool {
        abort 0
    }

    public fun migrate_v2(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u16
    ) {
        abort 0
    }

    public(friend) fun monitor_cycle_end() {
        abort 0
    }

    public(friend) fun on_new_epoch() {
        abort 0
    }

    public fun revoke_authorization(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun stop_system_tasks(
        arg0: &signer,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public entry fun stop_tasks(
        arg0: &signer,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public fun update_config(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: u64,
        arg7: u8,
        arg8: u16
    ) {
        abort 0
    }

    public fun update_config_v2(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u8,
        arg6: u64,
        arg7: u8,
        arg8: u16,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u16
    ) {
        abort 0
    }

    public fun withdraw_automation_task_fees(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

}
