/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::events`.
/// Signatures only; all function bodies abort.
module atmos::events {

    struct BoostActivated has drop, store {
        user_address: address,
        boost_type: u64,
        multiplier: u64,
        duration_hours: u64,
        expires_at: u64,
        timestamp: u64,
    }

    struct ChestStored has drop, store {
        user_address: address,
        chest_type: u64,
        chest_level: u64,
        timestamp: u64,
    }

    struct DayMarkedActive has drop, store {
        user_address: address,
        year: u64,
        month: u64,
        day: u64,
        current_streak: u64,
        timestamp: u64,
    }

    struct FeeRebateActivated has drop, store {
        user_address: address,
        rebate_percentage: u64,
        duration_hours: u64,
        expires_at: u64,
        timestamp: u64,
    }

    struct FollowEvent has drop, store {
        follower_address: address,
        target_address: address,
        action: std::string::String,
        follower_new_following_count: u64,
        target_new_followers_count: u64,
        timestamp: u64,
    }

    struct ItemPurchasedEvent has drop, store {
        buyer: address,
        item_id: u64,
        item_price: u64,
        quantity: u64,
        payment_token: std::string::String,
        payment_amount: u64,
        purchase_timestamp: u64,
    }

    struct MissionCompleted has drop, store {
        user_address: address,
        mission_id: u64,
        level: u64,
        timestamp: u64,
    }

    struct MissionProgressUpdated has drop, store {
        user_address: address,
        mission_id: u64,
        old_progress: u64,
        new_progress: u64,
        target: u64,
        timestamp: u64,
    }

    struct MissionRewardClaimed has drop, store {
        user_address: address,
        mission_id: u64,
        level: u64,
        reward_type: u64,
        reward_amount: u64,
        timestamp: u64,
    }

    struct MonthlyStreakReset has drop, store {
        user_address: address,
        year: u64,
        month: u64,
        final_streak: u64,
        total_days_active: u64,
        timestamp: u64,
    }

    struct ProfilePicChanged has drop, store {
        user_address: address,
        old_profile_pic_url: std::string::String,
        new_profile_pic_url: std::string::String,
        timestamp: u64,
    }

    struct RewardAdded has drop, store {
        user_address: address,
        reward_type: u64,
        quantity: u64,
        rarity: u8,
        source: std::string::String,
        timestamp: u64,
    }

    struct RewardConsumed has drop, store {
        user_address: address,
        reward_type: u64,
        quantity: u64,
        timestamp: u64,
    }

    struct SeasonalMissionsReset has drop, store {
        user_address: address,
        season: u64,
        timestamp: u64,
    }

    struct StreakRestored has drop, store {
        user_address: address,
        year: u64,
        month: u64,
        old_streak: u64,
        restored_streak: u64,
        timestamp: u64,
    }

    struct StreakRewardClaimed has drop, store {
        user_address: address,
        year: u64,
        month: u64,
        day: u64,
        streak_day: u64,
        xp_reward: u64,
        timestamp: u64,
    }

    struct UserProfileState has drop, store {
        username: std::string::String,
        profile_pic_url: std::string::String,
        current_xp: u64,
        current_level: u64,
        current_streak: u64,
        followers_count: u64,
        following_count: u64,
        total_active_days: u64,
        timestamp: u64,
        wallet_address: address,
        season_start_level: u64,
        season_joined_at: u64,
        last_xp_reset_season: u64,
        highest_streak_this_season: u64,
        created_at: u64,
        updated_at: u64,
    }

    struct UsernameChanged has drop, store {
        user_address: address,
        old_username: std::string::String,
        new_username: std::string::String,
        timestamp: u64,
    }

    struct XPUpdated has drop, store {
        user_address: address,
        old_xp: u64,
        new_xp: u64,
        xp_gained: u64,
        old_level: u64,
        new_level: u64,
        level_up: bool,
        timestamp: u64,
    }

    public(friend) fun emit_boost_activated_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_chest_stored_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_fee_rebate_activated_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public(friend) fun emit_follow_event(
        arg0: address,
        arg1: address,
        arg2: std::string::String,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_inventory_reward_added_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u8,
        arg4: std::string::String,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_inventory_reward_consumed_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_item_purchased_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: std::string::String,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public(friend) fun emit_mission_completed_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_mission_progress_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_mission_reward_claimed_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_monthly_streak_reset_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_profilepic_change_event(
        arg0: address,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_seasonal_mission_reset_event(
        arg0: address,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public(friend) fun emit_streak_day_marked_active_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_streak_restored_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public(friend) fun emit_streak_reward_claimed_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public(friend) fun emit_user_snapshot(
        arg0: std::string::String,
        arg1: std::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: address,
        arg9: u64,
        arg10: u64,
        arg11: u64,
        arg12: u64,
        arg13: u64,
        arg14: u64
    ) {
        abort 0
    }

    public(friend) fun emit_username_change_event(
        arg0: address,
        arg1: std::string::String,
        arg2: std::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public(friend) fun emit_xp_upadates_event(
        arg0: address,
        arg1: u64,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: u64
    ) {
        abort 0
    }

}
