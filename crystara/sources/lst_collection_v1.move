/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::lst_collection_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::lst_collection_v1 {

    struct APYTier has copy, drop, store, key {
        stake_amount: u64,
        apy_bonus: u64,
    }

    struct APYTierUpdatedEvent has drop, store {
        validator_name: supra_framework::string::String,
        tiers: vector<crystara::lst_collection_v1::APYTier>,
        timestamp: u64,
    }

    struct ClientExample has store {
        dummy_field: bool,
    }

    struct DVRFRequestedEvent has drop, store {
        nft_address: address,
        owner: address,
        nonce: u64,
        stake_amount: u64,
        timestamp: u64,
    }

    struct EggHatchedEvent has drop, store {
        nft_address: address,
        owner: address,
        element: supra_framework::string::String,
        seed: u256,
        was_rescue: bool,
        timestamp: u64,
    }

    struct FeeDistributedEvent has drop, store {
        fee_recipient: address,
        validator_name: supra_framework::string::String,
        fee_amount: u64,
        timestamp: u64,
    }

    struct LSTNFTData has key {
        resource_signer_cap: supra_framework::account::SignerCapability,
        resource_signer_address: address,
        burn_ref: supra_framework::option::Option<0x4::token::BurnRef>,
        transfer_ref: supra_framework::option::Option<supra_framework::object::TransferRef>,
        mutator_ref: supra_framework::option::Option<0x4::token::MutatorRef>,
        property_mutator_ref: 0x4::property_map::MutatorRef,
        token_id: u64,
        nft_user_net_deposit_amount: u64,
        nft_user_net_withdrawn_amount: u64,
        initial_mint_timestamp: u64,
        nft_held_supra_amount: u64,
        total_yield_generated: u64,
        last_claimed_timestamp: u64,
        streak_bonus_apy_time_in_microseconds: u64,
        current_net_bonus_apy: u64,
        delegation_validator_name: supra_framework::option::Option<supra_framework::string::String>,
        delegation_pool_address: address,
        validator_transitioning: supra_framework::option::Option<crystara::lst_collection_v1::ValidatorTransitioning>,
        base_nft_element_type: supra_framework::string::String,
        nft_evolution_level: u8,
        extended_strings: supra_framework::table::Table<supra_framework::string::String, supra_framework::string::String>,
        extended_bools: supra_framework::table::Table<supra_framework::string::String, bool>,
        extended_u64: supra_framework::table::Table<supra_framework::string::String, u64>,
        extended_u256: supra_framework::table::Table<supra_framework::string::String, u256>,
    }

    struct MintLSTNFTEvent has drop, store {
        nft_address: address,
        owner: address,
        nft_held_supra_amount: u64,
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
        timestamp: u64,
        current_net_bonus_apy: u64,
    }

    struct NFTEvolvedEvent has drop, store {
        nft_address: address,
        owner: address,
        evolution_name: supra_framework::string::String,
        evolution_uri: supra_framework::string::String,
        timestamp: u64,
        evolution_cost: u64,
    }

    struct NFTLSTBurnedEvent has drop, store {
        nft_address: address,
        owner: address,
        timestamp: u64,
    }

    struct NFTResourceFundsUpdateEvent has drop, store {
        nft_address: address,
        owner: address,
        action: supra_framework::string::String,
        action_amount: u64,
        new_nft_resource_balance: u64,
        timestamp: u64,
    }

    struct NFTYieldClaimEvent has drop, store {
        nft_address: address,
        owner: address,
        nft_uuid: u64,
        nft_user_net_deposit_amount: u64,
        nft_user_net_withdrawn_amount: u64,
        nft_balance_total: u64,
        nft_balance_in_resource: u64,
        nft_balance_active_stake: u64,
        nft_balance_pending_inactive: u64,
        nft_balance_inactive_stake: u64,
        nft_last_claimed_timestamp: u64,
        nft_streak_time: u64,
        nft_reputation_score: u64,
        platform_fee_value: u64,
        bonus_yield_amount: u64,
        nft_current_bonus_apy: u64,
        validator_name: supra_framework::string::String,
        validator_total_funds_remaining: u64,
        validator_total_distributed: u128,
        validator_total_principle_staked: u128,
        validator_total_deposited: u128,
        timestamp: u64,
        crystara_bonus_yield_amount: u64,
        crystara_bonus_apy: u64,
    }

    struct PendingReward has drop, store {
        nft_address: address,
        nonce: u64,
        stake_amount: u64,
        owner: address,
    }

    struct PendingRewards has key {
        rewards: supra_framework::table::Table<u64, crystara::lst_collection_v1::PendingReward>,
    }

    struct PermitCap has key {
        permit: 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<crystara::lst_collection_v1::ClientExample>,
    }

    struct ResourceInfo has key {
        signer_cap: supra_framework::account::SignerCapability,
        signer_address: address,
        collection_object_address: address,
        mutator_ref: supra_framework::option::Option<0x4::collection::MutatorRef>,
        royalty_mutator_ref: supra_framework::option::Option<0x4::royalty::MutatorRef>,
        token_id_counter: u64,
    }

    struct StakeUpdateToLSTNFTEvent has drop, store {
        nft_address: address,
        owner: address,
        action: supra_framework::string::String,
        action_amount: u64,
        net_staked_amount: u64,
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
        timestamp: u64,
        new_net_bonus_apy: u64,
        current_streak_bonus_apy: u64,
    }

    struct StreakTierUpdatedEvent has drop, store {
        validator_name: supra_framework::string::String,
        tiers: vector<crystara::lst_collection_v1::TimeStreakTier>,
        timestamp: u64,
    }

    struct TimeStreakTier has copy, drop, store, key {
        streak_time_in_microseconds: u64,
        apy_bonus: u64,
    }

    struct ValidatorAddedEvent has drop, store {
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
    }

    struct ValidatorFundsDepositedEvent has drop, store {
        validator_name: supra_framework::string::String,
        deposited_amount: u64,
        total_deposited: u128,
        timestamp: u64,
    }

    struct ValidatorStatusUpdatedEvent has drop, store {
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
        enabled: bool,
    }

    struct ValidatorStructure has store, key {
        signer_cap: supra_framework::account::SignerCapability,
        signer_address: address,
        validator_enabled: bool,
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
        total_distributed: u128,
        total_principle_staked: u128,
        total_deposited: u128,
        total_withdrawn: u128,
        tiered_apy_bonus: vector<crystara::lst_collection_v1::APYTier>,
        micro_time_streak_bonus_apy: vector<crystara::lst_collection_v1::TimeStreakTier>,
        extended_strings: supra_framework::table::Table<supra_framework::string::String, supra_framework::string::String>,
        extended_bools: supra_framework::table::Table<supra_framework::string::String, bool>,
        extended_u64: supra_framework::table::Table<supra_framework::string::String, u64>,
        extended_u256: supra_framework::table::Table<supra_framework::string::String, u256>,
    }

    struct ValidatorTransitioning has store, key {
        is_removing_stake_from_any_validator: bool,
        validator_name: supra_framework::string::String,
        validator_admin_address: address,
        validator_delegation_address: address,
        bonus_paused_since_timestamp: u64,
        switch_state: supra_framework::string::String,
    }

    struct ValidatorWithdrawEvent has drop, store {
        validator_name: supra_framework::string::String,
        withdrawn_amount: u64,
        remaining_balance: u64,
        timestamp: u64,
    }

    struct Validators has key {
        validators: supra_framework::table::Table<supra_framework::string::String, crystara::lst_collection_v1::ValidatorStructure>,
    }

    public entry fun add_apy_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_contract_to_vrf_whitelist(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun add_streak_bonus_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_validator(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: address,
        arg3: address
    ) {
        abort 0
    }

    public entry fun admin_rescue_hatch(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun burn_nft<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun calculate_apy_yield(
        arg0: u64,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): (u64, u64, u64) {
        abort 0
    }

    public entry fun close_nft_and_withdraw_all<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun deposit_to_nft<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun deposit_validator_funds<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun evolve_nft<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun get_apy_tiers(
        arg0: supra_framework::string::String
    ): vector<crystara::lst_collection_v1::APYTier> {
        abort 0
    }

    #[view]
    public fun get_bonus_apy_tier_for_validator(
        arg0: u64,
        arg1: supra_framework::string::String
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_current_principal_amount(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_nft_balance<T0>(
        arg0: address
    ): (u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_nft_data<T0>(
        arg0: vector<address>
    ): vector<vector<supra_framework::string::String>> {
        abort 0
    }

    #[view]
    public fun get_nft_data_for_one_nft<T0>(
        arg0: address
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_progress_to_next_tier(
        arg0: address
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun get_progress_to_next_tier_breakdown(
        arg0: address
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_streak_bonus_tier_for_validator(
        arg0: u64,
        arg1: supra_framework::string::String
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_streak_tiers(
        arg0: supra_framework::string::String
    ): vector<crystara::lst_collection_v1::TimeStreakTier> {
        abort 0
    }

    #[view]
    public fun get_validator_info(
        arg0: supra_framework::string::String
    ): (bool, address, address, u128, u128, u128) {
        abort 0
    }

    public entry fun initiate_closure_of_validator<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun mint_lst_nft<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun nft_streak_and_claim_yield<T0>(
        arg0: &signer,
        arg1: address,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun receive_dvrf(
        arg0: u64,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: address,
        arg4: u8,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun remove_apy_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun remove_streak_bonus_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_validator_status(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun setup(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun setup_example_validator<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun simulate_claimable_yield<T0>(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun unstake_all_from_validator<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun unstake_some_from_validator<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun update_apy_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun update_streak_bonus_tier(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun withdraw_all_validator_funds<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun withdraw_some_available_coins_from_nft_resource<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun withdraw_validator_funds<T0>(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }
}
