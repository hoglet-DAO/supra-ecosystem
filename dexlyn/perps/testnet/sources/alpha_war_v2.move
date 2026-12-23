/// Interface extracted from Supra testnet ABI for `0x7d9ce413dfde11c1cd75aa46f1b79864f0717dc0b99de086359b51e922fbf03d::alpha_war_v2`.
/// Signatures only; all function bodies abort.
module dexlyn::alpha_war_v2 {

    struct AccountQualificationEvent has copy, drop, store {
        suprans: std::string::String,
        id: u64,
        timestamp: u64,
    }

    struct AddMilestoneEvent has copy, drop, store {
        at_day: u64,
        reward: u256,
        timestamp: u64,
    }

    struct AlphaWarRewardsTransferredEvent has copy, drop, store {
        amount: u64,
        timestamp: u64,
    }

    struct AlphaWarSessionEndEvent has copy, drop, store {
        end_time: u64,
        targeted_qualified_account: u64,
        timestamp: u64,
    }

    struct AlphaWarSessionStateEvent has copy, drop, store {
        start_time: u64,
        grace_period: u64,
        targeted_qualified_account: u64,
        timestamp: u64,
    }

    struct AlphaWarState has key {
        total_qualified_accounts: u64,
        total_unqualified_accounts: u64,
        total_qualified_volume: u256,
        total_unqualified_volume: u256,
        targeted_qualified_account: u64,
        session_start: u64,
        session_grace_period_start: u64,
        session_grace_period: u64,
        rewards: u64,
        reward_token_address: std::string::String,
        extend_ref: supra_framework::object::ExtendRef,
        admin: address,
        min_qualified_volume: u256,
        min_trade: u8,
        account_qualification_id: u64,
        point_added_id: u64,
        buy_freeze_id: u64,
        levels: vector<dexlyn::alpha_war_v2::LevelConfig>,
        milestone: supra_framework::smart_table::SmartTable<u64, u256>,
    }

    struct ChangeAdminEvent has copy, drop, store {
        old_admin: address,
        new_admin: address,
        timestamp: u64,
    }

    struct ChangeMinVolumeAndTradeEvent has copy, drop, store {
        old_min_volume: u256,
        new_min_volume: u256,
        old_min_trade: u8,
        new_min_trade: u8,
        timestamp: u64,
    }

    struct ChangeTargetedQualifiedAccountEvent has copy, drop, store {
        old_targeted_qualified_account: u64,
        new_targeted_qualified_account: u64,
        timestamp: u64,
    }

    struct ClaimAlphaWarReward has copy, drop, store {
        suprans: std::string::String,
        user_address: address,
        reward: u64,
        contributed_volume: u256,
        timestamp: u64,
    }

    struct CoinPairAddedEvent has copy, drop, store {
        coin_info: std::string::String,
        pair_id: u64,
        timestamp: u64,
    }

    struct FreezeBuyEvent has copy, drop, store {
        suprans: std::string::String,
        user: address,
        freeze_buy_cost: u256,
        last_trade_time: u64,
        timestamp: u64,
        buy_days: u64,
        id: u64,
    }

    struct LevelConfig has drop, store {
        min_points: u256,
        max_points: u256,
        base_cost: u256,
        max_multiplier_per_level: u64,
    }

    struct MilestoneRewardAddedEvent has copy, drop, store {
        suprans: std::string::String,
        user: address,
        is_qualified: bool,
        days: u64,
        milestone_reward: u256,
        timestamp: u64,
        id: u64,
    }

    struct PointAddedEvent has copy, drop, store {
        suprans: std::string::String,
        is_qualified: bool,
        points_added: u256,
        new_volume: u256,
        new_total_volume: u256,
        event_type: u64,
        timestamp: u64,
        id: u64,
    }

    struct PositionPath has store {
        is_qualified: bool,
        volume: u256,
        transactions: u8,
    }

    struct RemoveMilestoneEvent has copy, drop, store {
        at_day: u64,
        timestamp: u64,
    }

    struct StartSessionGracePeriodEvent has copy, drop, store {
        start_time: u64,
        timestamp: u64,
    }

    struct Streak has store {
        max_streak: u64,
        days: u64,
        last_trade_time: u64,
        last_freeze_buy_time: u64,
        freeze_buy_count: u64,
        milestone_rewards: supra_framework::smart_table::SmartTable<u64, u256>,
    }

    struct StreakBrokenEvent has copy, drop, store {
        user: address,
        suprans: std::string::String,
        last_trade_time: u64,
        max_streak: u64,
        days: u64,
        timestamp: u64,
        id: u64,
    }

    struct StreakIncrementEvent has copy, drop, store {
        user: address,
        suprans: std::string::String,
        days: u64,
        max_streak: u64,
        timestamp: u64,
        id: u64,
    }

    struct TierEvent has copy, drop, store {
        is_add_to_specific_index: bool,
        tier_index: u64,
        tier_min_points: u256,
        tier_max_points: u256,
        tier_freeze_base_cost: u256,
        tier_max_multiplier_per_level: u64,
        timestamp: u64,
        event_type: u8,
    }

    struct UnqualifyUserEvent has copy, drop, store {
        suprans: std::string::String,
        is_qualified: bool,
        position_size_path_is_qualified: bool,
        position_size_path_transactions: u8,
        position_size_path_volume: u256,
        is_qualified_vedxlyn_staking_path: bool,
        timestamp: u64,
    }

    struct UserAlphaWarState has key {
        suprans: std::string::String,
        raw_volume: u256,
        unqualified_volume: u256,
        qualified_volume: u256,
        is_qualified: bool,
        position_size_path: dexlyn::alpha_war_v2::PositionPath,
        is_qualified_vedxlyn_staking_path: bool,
        task_points: vector<u64>,
        streak: dexlyn::alpha_war_v2::Streak,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct VeDXLYNStaking has key {
        nfts: supra_framework::smart_table::SmartTable<address, std::string::String>,
    }

    struct VolumeUpdateEvent has copy, drop, store {
        id: u64,
        user: address,
        suprans: std::string::String,
        raw_volume: u256,
        volume: u256,
        is_qualified: bool,
        user_total: u256,
        global_total: u256,
        timestamp: u64,
    }

    public entry fun add_milestone(
        arg0: &signer,
        arg1: u64,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun add_points(
        arg0: &signer,
        arg1: vector<std::string::String>,
        arg2: vector<u256>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_tier(
        arg0: &signer,
        arg1: bool,
        arg2: u64,
        arg3: u256,
        arg4: u256,
        arg5: u256,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun buy_streaks_freeze(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun change_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun change_min_volume_and_trade(
        arg0: &signer,
        arg1: u256,
        arg2: u8
    ) {
        abort 0
    }

    public entry fun change_reward_token_address(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun change_targeted_qualified_account(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_alpha_war_reward<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun end_game(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_alpha_war_address(): address {
        abort 0
    }

    #[view]
    public fun get_alpha_war_state(): (u64, u64, u256, u256, u64, u64, u64, u64, u64, std::string::String, u256, u8, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_level_configration(
        arg0: u64
    ): (u256, u256, u256, u64) {
        abort 0
    }

    #[view]
    public fun get_user_alpha_war_state(
        arg0: std::string::String
    ): (std::string::String, bool, bool, u256, u8, bool, u256, u256, u256, u64, u64, u64, u64, u64, u64, vector<u64>, u64) {
        abort 0
    }

    #[view]
    public fun get_user_multiplier(
        arg0: std::string::String
    ): u64 {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun is_user_alpha_war_state_exist(
        arg0: std::string::String
    ): bool {
        abort 0
    }

    #[view]
    public fun is_user_trading_game_state_exist(
        arg0: std::string::String
    ): bool {
        abort 0
    }

    public(friend) fun manage_points_with_position_path_pillar<T0>(
        arg0: address,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun manage_vedxlyn_path(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun remove_milestone(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun remove_tier(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun start_game(
        arg0: &signer,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun transfer_rewards<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun unqualify_user(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun update_tier(
        arg0: &signer,
        arg1: u64,
        arg2: u256,
        arg3: u256,
        arg4: u256,
        arg5: u64
    ) {
        abort 0
    }

}
