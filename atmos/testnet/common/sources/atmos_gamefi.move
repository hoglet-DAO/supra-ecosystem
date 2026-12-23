/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::atmos_gamefi`.
/// Signatures only; all function bodies abort.
module atmos::atmos_gamefi {

    struct ActiveBoost has copy, drop, store {
        boost_type: u64,
        multiplier: u64,
        expires_at: u64,
        activated_at: u64,
        boost_category: u8,
    }

    struct ActiveFeeRebate has copy, drop, store {
        rebate_percentage: u64,
        expires_at: u64,
        activated_at: u64,
    }

    struct CampaignClaimStore has key {
        campaign_id_to_claims: supra_framework::smart_table::SmartTable<u64, supra_framework::smart_table::SmartTable<address, bool>>,
    }

    struct ChestConfig has key {
        chest_levels: supra_framework::table::Table<u64, vector<u64>>,
        initialized: bool,
    }

    struct ChestInfo has drop, store {
        chest_type: u64,
        chest_name: std::string::String,
        level: u64,
        is_claimed: bool,
    }

    struct ChestInventoryItem has drop {
        chest_type: u64,
        chest_name: std::string::String,
        quantity: u64,
    }

    struct ChestLevelInfo has drop {
        level: u64,
        chest_type: u64,
        chest_name: std::string::String,
    }

    struct ChestOpened has drop, store {
        user_address: address,
        chest_type: u64,
        rewards_received: vector<atmos::atmos_gamefi::Reward>,
        timestamp: u64,
    }

    struct DayActivity has drop, store {
        day: u64,
        is_active: bool,
        reward_claimed: bool,
        xp_reward: u64,
    }

    struct DayData has copy, drop, store {
        timestamp_marked: u64,
        streak_position: u64,
        xp_reward: u64,
        is_claimed: bool,
        is_ticket_restored: bool,
    }

    struct DayStatus has drop, store {
        day: u64,
        is_active: bool,
        has_claimed: bool,
        can_claim: bool,
        xp_reward: u64,
        streak_day: u64,
    }

    struct DayStatusWithFullDate has drop, store {
        year: u64,
        month: u64,
        day: u64,
        is_active: bool,
        has_claimed: bool,
        can_claim: bool,
        xp_reward: u64,
        streak_day: u64,
    }

    struct FollowData has key {
        following: supra_framework::smart_table::SmartTable<address, u64>,
        followers: supra_framework::smart_table::SmartTable<address, u64>,
        created_at: u64,
        updated_at: u64,
    }

    struct MissionInfo has drop {
        mission_id: u64,
        name: std::string::String,
        description: std::string::String,
        mission_type: u64,
        category: u64,
        current_target: u64,
        current_reward_amount: u64,
        reward_type: u64,
        is_active: bool,
    }

    struct MissionProgress has store {
        current_value: u64,
        current_level: u64,
        max_level_reached: u64,
        rewards_claimed: supra_framework::smart_table::SmartTable<u64, bool>,
        last_updated: u64,
    }

    struct MonthStreakDetails has drop {
        year: u64,
        month: u64,
        days_in_month: u64,
        current_streak: u64,
        highest_streak_this_month: u64,
        total_active_days: u64,
        total_claimable_xp: u64,
        total_claimed_xp: u64,
        total_unclaimed_xp: u64,
        day_statuses: vector<atmos::atmos_gamefi::DayStatus>,
    }

    struct MonthStreakDetailsV2 has drop {
        year: u64,
        month: u64,
        days_in_month: u64,
        current_streak: u64,
        highest_streak_this_month: u64,
        total_active_days: u64,
        total_claimable_xp: u64,
        total_claimed_xp: u64,
        total_unclaimed_xp: u64,
        day_statuses: vector<atmos::atmos_gamefi::DayStatusWithFullDate>,
    }

    struct MonthlyStreakStatus has drop {
        current_streak: u64,
        highest_streak_this_month: u64,
        total_active_days_this_month: u64,
        year: u64,
        month: u64,
        days_in_month: u64,
        active_days: vector<atmos::atmos_gamefi::DayActivity>,
        total_claimable_xp: u64,
        total_claimed_xp: u64,
    }

    struct ProfileRegistry has key {
        profiles: supra_framework::smart_vector::SmartVector<address>,
        users_with_follow_data: supra_framework::smart_table::SmartTable<address, bool>,
        username_to_address: supra_framework::smart_table::SmartTable<std::string::String, address>,
        counter: u64,
        reset_ts: u64,
        reset_counter: u64,
    }

    struct RandomState has copy, drop {
        seed: u64,
        position: u8,
    }

    struct RarityPool has drop, store {
        common_rewards: vector<u64>,
        uncommon_rewards: vector<u64>,
        rare_rewards: vector<u64>,
        epic_rewards: vector<u64>,
    }

    struct RarityWeightPool has drop {
        common_weights: vector<u64>,
        uncommon_weights: vector<u64>,
        rare_weights: vector<u64>,
        epic_weights: vector<u64>,
    }

    struct Reward has copy, drop, store {
        reward_type: u64,
        reward_amount: u64,
        rarity: u8,
    }

    struct RewardConfig has key {
        reward_definitions: supra_framework::smart_table::SmartTable<u64, atmos::atmos_gamefi::RewardDefinition>,
    }

    struct RewardDefinition has drop, store {
        reward_type: u64,
        name: std::string::String,
        description: std::string::String,
        rarity: u8,
        is_stackable: bool,
        is_consumable: bool,
        has_duration: bool,
        duration_hours: u64,
        is_value_variable: bool,
        min_value: u64,
        max_value: u64,
        is_limited_supply: bool,
        max_distributable: u256,
        distributed: u256,
    }

    struct RewardInventoryItem has drop {
        reward_type: u64,
        quantity: u64,
        rarity: u8,
        obtained_at: u64,
    }

    struct RewardItem has copy, drop, store {
        reward_type: u64,
        quantity: u64,
        rarity: u8,
        obtained_at: u64,
    }

    struct StoreConfig has key {
        prices_by_id: supra_framework::smart_table::SmartTable<u64, u64>,
        purchase_amt_by_id: supra_framework::smart_table::SmartTable<u64, u64>,
        collection_amt_by_id: supra_framework::smart_table::SmartTable<u64, u64>,
        purchase_amt_by_address: supra_framework::smart_table::SmartTable<address, supra_framework::smart_table::SmartTable<u64, u64>>,
    }

    struct StreakConfig has key {
        daily_xp_rewards: vector<u64>,
        initialized: bool,
    }

    struct UsedRewardsTracker has drop {
        common_used: vector<u64>,
        uncommon_used: vector<u64>,
        rare_used: vector<u64>,
        epic_used: vector<u64>,
    }

    struct UserChestStatus has drop {
        total_claimed: u64,
        total_claimable: u64,
        total_upcoming: u64,
        claimed_chests: vector<atmos::atmos_gamefi::ChestInfo>,
        claimable_chests: vector<atmos::atmos_gamefi::ChestInfo>,
        upcoming_chests: vector<atmos::atmos_gamefi::ChestInfo>,
    }

    struct UserDetailsRes has drop, key {
        wallet_address: address,
        username: std::string::String,
        profile_pic_url: std::string::String,
        current_xp: u64,
        current_level: u64,
        current_level_start_xp: u64,
        current_level_end_xp: u64,
        current_streak: u64,
        followers_count: u64,
        following_count: u64,
        season_start_level: u64,
        season_joined_at: u64,
        last_xp_reset_season: u64,
        highest_streak_this_season: u64,
        total_active_days: u64,
        created_at: u64,
        updated_at: u64,
    }

    struct UserInventory has store, key {
        rewards: supra_framework::smart_table::SmartTable<u64, atmos::atmos_gamefi::RewardItem>,
        unopened_chests: supra_framework::smart_table::SmartTable<u64, u64>,
        active_xp_boost: vector<atmos::atmos_gamefi::ActiveBoost>,
        active_fee_rebate: vector<atmos::atmos_gamefi::ActiveFeeRebate>,
        created_at: u64,
        updated_at: u64,
    }

    struct UserInventoryDetails has drop {
        user_address: address,
        rewards: supra_framework::simple_map::SimpleMap<u64, atmos::atmos_gamefi::RewardItem>,
        unopened_chests: supra_framework::simple_map::SimpleMap<u64, u64>,
        active_xp_boost: vector<atmos::atmos_gamefi::ActiveBoost>,
        active_fee_rebate: vector<atmos::atmos_gamefi::ActiveFeeRebate>,
        created_at: u64,
        updated_at: u64,
    }

    struct UserMissionData has key {
        user_address: address,
        mission_progress: supra_framework::smart_table::SmartTable<u64, atmos::atmos_gamefi::MissionProgress>,
        current_season: u64,
        total_missions_completed: u64,
        total_xp_earned: u64,
        created_at: u64,
        updated_at: u64,
    }

    struct UserMissionInfo has drop {
        mission_id: u64,
        name: std::string::String,
        description: std::string::String,
        mission_type: u64,
        category: u64,
        target: u64,
        reward_amount: u64,
        reward_type: u64,
        is_active: bool,
        current_progress: u64,
        current_level: u64,
        is_completed: bool,
        can_claim: bool,
    }

    struct UserMissionStatus has drop {
        mission_id: u64,
        current_progress: u64,
        current_level: u64,
        current_target: u64,
        is_completed: bool,
        can_claim: bool,
        reward_type: u64,
        reward_amount: u64,
    }

    struct UserProfile has store, key {
        wallet_address: address,
        username: std::string::String,
        profile_pic_url: std::string::String,
        current_xp: u64,
        current_level: u64,
        current_streak: u64,
        followers_count: u64,
        following_count: u64,
        season_start_level: u64,
        season_joined_at: u64,
        last_xp_reset_season: u64,
        highest_streak_this_season: u64,
        total_active_days: u64,
        created_at: u64,
        updated_at: u64,
    }

    struct UserStreakData has key {
        user_address: address,
        current_streak: u64,
        highest_streak_this_month: u64,
        last_active_timestamp: u64,
        last_active_year: u64,
        last_active_month: u64,
        last_active_day: u64,
        active_days: supra_framework::smart_table::SmartTable<u64, supra_framework::smart_table::SmartTable<u64, atmos::atmos_gamefi::DayData>>,
        current_tracked_year: u64,
        current_tracked_month: u64,
        total_days_active_all_time: u64,
        total_xp_earned_from_streaks: u64,
        created_at: u64,
        updated_at: u64,
    }

    public entry fun activate_fee_rebate(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun activate_xp_boost(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun change_profile_pic(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun change_ticket_price_admin(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun change_username(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public entry fun claim_campaign_rewards(
        arg0: &signer,
        arg1: u64,
        arg2: address,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: vector<u8>
    ) {
        abort 0
    }

    public entry fun claim_mission_reward(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun claim_streak_reward(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun claim_xp_reward(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun create_user_profile(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun follow_user_entry(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun get_all_chests_with_info(): vector<atmos::atmos_gamefi::ChestLevelInfo> {
        abort 0
    }

    #[view]
    public fun get_all_user_missions_with_progress(
        arg0: address
    ): vector<atmos::atmos_gamefi::UserMissionInfo> {
        abort 0
    }

    #[view]
    public fun get_current_xp_multiplier(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_effective_streak_user(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_month_streak_details_with_date(
        arg0: address
    ): atmos::atmos_gamefi::MonthStreakDetailsV2 {
        abort 0
    }

    #[view]
    public fun get_reward_balance(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_reward_count(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_ticket_prices(): (u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_user_details(
        arg0: address
    ): atmos::atmos_gamefi::UserDetailsRes {
        abort 0
    }

    #[view]
    public fun get_user_details_if_exist_multi(
        arg0: vector<address>
    ): vector<atmos::atmos_gamefi::UserDetailsRes> {
        abort 0
    }

    #[view]
    public fun get_user_details_multi(
        arg0: vector<address>
    ): vector<atmos::atmos_gamefi::UserDetailsRes> {
        abort 0
    }

    #[view]
    public fun get_user_full_inventory(
        arg0: address
    ): atmos::atmos_gamefi::UserInventoryDetails {
        abort 0
    }

    #[view]
    public fun get_user_mission_with_progress(
        arg0: address,
        arg1: u64
    ): atmos::atmos_gamefi::UserMissionInfo {
        abort 0
    }

    #[view]
    public fun has_claimed_campaign_rewards(
        arg0: address,
        arg1: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun is_following(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public fun mark_day_active(
        arg0: &signer,
        arg1: &signer
    ) {
        abort 0
    }

    public entry fun open_chest_rewards(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun purchase_ticket(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public fun record_liquidity_add_and_lock_mission(
        arg0: &signer,
        arg1: &signer,
        arg2: u64,
        arg3: address,
        arg4: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg5: vector<u64>,
        arg6: bool
    ) {
        abort 0
    }

    public fun record_liquidity_add_mission(
        arg0: &signer,
        arg1: &signer,
        arg2: u64,
        arg3: address,
        arg4: address,
        arg5: u64,
        arg6: bool
    ) {
        abort 0
    }

    public fun record_pump_boost(
        arg0: &signer,
        arg1: &signer,
        arg2: std::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public fun record_pump_token_creator_missions(
        arg0: &signer,
        arg1: &signer,
        arg2: address,
        arg3: std::string::String,
        arg4: bool,
        arg5: bool,
        arg6: bool
    ) {
        abort 0
    }

    public fun record_pump_trade(
        arg0: &signer,
        arg1: &signer,
        arg2: std::string::String,
        arg3: bool,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public fun record_swap(
        arg0: &signer,
        arg1: &signer,
        arg2: u64,
        arg3: u64,
        arg4: std::string::String,
        arg5: std::string::String
    ) {
        abort 0
    }

    public entry fun season_end_reset_data(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun unfollow_user_entry(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun use_pump_boost_ticket(
        arg0: &signer,
        arg1: &signer,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun use_streak_restore_ticket(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun user_exists(
        arg0: address
    ): bool {
        abort 0
    }

}
