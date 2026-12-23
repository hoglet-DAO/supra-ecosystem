/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::locker`.
/// Signatures only; all function bodies abort.
module atmos::locker {

    struct CampaignInfo has drop {
        token_metadata_addr: address,
        reward_metadata_addr_token_a: address,
        reward_metadata_addr_token_b: address,
        start_time: u64,
        end_time: u64,
        total_reward_amount_token_a: u64,
        total_reward_amount_token_b: u64,
        min_lock_duration_seconds: u64,
        total_points: u128,
        participant_count: u64,
    }

    struct CampaignInfoResponse has drop {
        token_metadata_addr: address,
        reward_metadata_addr_token_a: address,
        reward_metadata_addr_token_b: address,
        start_time: u64,
        end_time: u64,
        total_reward_amount_token_a: u64,
        total_reward_amount_token_b: u64,
        min_lock_duration_seconds: u64,
        total_points: u128,
        participant_count: u64,
        total_locked_amount: u64,
    }

    struct CampaignParticipant has copy, drop, store {
        points: u128,
        claimed: bool,
        first_lock_time: u64,
    }

    struct CampaignStore has key {
        campaigns: supra_framework::simple_map::SimpleMap<address, atmos::locker::LockCampaign>,
    }

    struct CampaignStoreV2 has key {
        campaigns: supra_framework::simple_map::SimpleMap<address, atmos::locker::LockCampaignV2>,
    }

    struct GlobalLockStore has copy, key {
        user_stores: supra_framework::simple_map::SimpleMap<address, atmos::locker::UserLockStore>,
    }

    struct LPCompositionSimulate has drop {
        pool: address,
        lp_balance: u64,
        tokens: vector<std::string::String>,
        withdrawn_amounts: vector<u64>,
    }

    struct LockCampaign has copy, drop, store {
        token_metadata_addr: address,
        start_time: u64,
        end_time: u64,
        total_reward_amount_token_a: u64,
        total_reward_amount_token_b: u64,
        min_lock_duration_seconds: u64,
        total_points: u128,
        participants: supra_framework::simple_map::SimpleMap<address, atmos::locker::CampaignParticipant>,
        reward_metadata_addr_token_a: address,
        reward_metadata_addr_token_b: address,
    }

    struct LockCampaignV2 has copy, drop, store {
        token_metadata_addr: address,
        start_time: u64,
        end_time: u64,
        total_reward_amount_token_a: u64,
        total_reward_amount_token_b: u64,
        min_lock_duration_seconds: u64,
        total_points: u128,
        participants: supra_framework::simple_map::SimpleMap<address, atmos::locker::CampaignParticipant>,
        reward_metadata_addr_token_a: address,
        reward_metadata_addr_token_b: address,
        total_locked: u64,
    }

    struct LockConfig has copy, drop, store {
        amount: u64,
        unlock_time: u64,
    }

    struct LockedTokensInfo has drop {
        fa_address: address,
        amount: u64,
        unlock_time: u64,
    }

    struct UserCampaignInfo has drop {
        points: u128,
        claimed: bool,
        estimated_rewards_token_a: u64,
        estimated_rewards_token_b: u64,
        first_lock_time: u64,
    }

    struct UserLockStore has copy, drop, store {
        locks: supra_framework::simple_map::SimpleMap<address, atmos::locker::LockConfig>,
    }

    public entry fun add_campaign_rewards_coin_entry<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun add_campaign_rewards_entry<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun add_farm_rewards_coin_entry<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun claim_campaign_rewards(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public entry fun claim_farm_rewards(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    #[view]
    public fun get_all_locked_tokens(
        arg0: address
    ): vector<atmos::locker::LockedTokensInfo> {
        abort 0
    }

    #[view]
    public fun get_campaign_details(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::CampaignInfoResponse {
        abort 0
    }

    #[view]
    public fun get_campaign_info(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::CampaignInfo {
        abort 0
    }

    #[view]
    public fun get_estimated_rewards(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_farm_details(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::CampaignInfoResponse {
        abort 0
    }

    public fun get_farm_details_multi(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>
    ): vector<atmos::locker::CampaignInfoResponse> {
        abort 0
    }

    #[view]
    public fun get_farm_details_multi_view(
        arg0: vector<address>
    ): vector<atmos::locker::CampaignInfoResponse> {
        abort 0
    }

    #[view]
    public fun get_locked_tokens_info(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_lp_composition_multi(
        arg0: vector<address>,
        arg1: vector<u64>
    ): vector<atmos::locker::LPCompositionSimulate> {
        abort 0
    }

    #[view]
    public fun get_lp_composition_multi_view(
        arg0: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg1: vector<u64>
    ): vector<atmos::locker::LPCompositionSimulate> {
        abort 0
    }

    #[view]
    public fun get_lp_composition_view(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg1: u64
    ): atmos::locker::LPCompositionSimulate {
        abort 0
    }

    #[view]
    public fun get_remaining_lock_time(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_total_locked_amount(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_campaign_info(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::UserCampaignInfo {
        abort 0
    }

    #[view]
    public fun get_user_farm_info(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::UserCampaignInfo {
        abort 0
    }

    #[view]
    public fun get_user_fram_info(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::UserCampaignInfo {
        abort 0
    }

    #[view]
    public fun get_user_locked_lp_composition_view(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): atmos::locker::LPCompositionSimulate {
        abort 0
    }

    #[view]
    public fun is_campaign_active(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    #[view]
    public fun is_locked(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): bool {
        abort 0
    }

    public entry fun lock_tokens(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun start_campaign_entry<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun start_farm_entry<T0, T1>(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: u64
    ) {
        abort 0
    }

    public entry fun unlock_tokens(
        arg0: &signer,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

}
