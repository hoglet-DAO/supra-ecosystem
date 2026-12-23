/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::poel_reward_manager`.
/// Signatures only; all function bodies abort.
module atmos::poel_reward_manager {

    struct NewStimulusRewardsEvent has drop, store {
        pool: address,
        stimulus_rewards: u64,
        total_stimulus_rewards: u64,
        timestamp: u64,
    }

    struct PoelConfig has store, key {
        iassets: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, bool>,
        pool_store: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, supra_framework::object::Object<atmos::poel_reward_manager::PoolPoelConfig>>,
        poel_pools_vec: supra_framework::smart_vector::SmartVector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        last_update_vec_idx: u64,
    }

    struct PoolPoelConfig has store, key {
        pool_address: address,
        extend_ref: supra_framework::object::ExtendRef,
        rewards_supra: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
        total_withdrawn_rewards_supra: u64,
        initial_assets: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        has_poel_asset: bool,
        poel_assets: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        poel_stores: vector<supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>>,
        total_stimulus_rewards: u64,
        pool_accumulator: atmos::reward_accumulator::PoolAccumulator,
        user_accumulators: supra_framework::smart_table::SmartTable<address, atmos::reward_accumulator::UserAccumulator>,
    }

    struct PoolRegisteredEvent has drop, store {
        pool: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        poel_object: supra_framework::object::Object<atmos::poel_reward_manager::PoolPoelConfig>,
        poel_assets: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        timestamp: u64,
    }

    struct RewardsClaimedEvent has drop, store {
        user: address,
        pool: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u64,
        timestamp: u64,
    }

    struct RewardsUpdatedEvent has drop, store {
        pool: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        total_rewards: u64,
        allocable_rewards: u64,
        allocated_rewards: u64,
        withdrawable_rewards: u64,
        withdrawn_rewards: u64,
        stimulus_rewards: u64,
        timestamp: u64,
    }

    #[view]
    public fun calculate_user_rewards_depriciated(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (u64, u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun calculate_user_rewards_realtime(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun check_claimable(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (bool, u64) {
        abort 0
    }

    public fun claim_user_rewards(
        arg0: &signer,
        arg1: &signer,
        arg2: &signer,
        arg3: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    #[view]
    public fun get_assets_poel_apy(
        arg0: vector<address>
    ): vector<u64> {
        abort 0
    }

    public fun get_next_pool_address(): (supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u64) {
        abort 0
    }

    #[view]
    public fun get_poel_pools(): vector<address> {
        abort 0
    }

    #[view]
    public fun get_pool_rewards_info(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (bool, u64, u64, u64, u64, u128) {
        abort 0
    }

    #[view]
    public fun get_pool_rewards_object(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): address {
        abort 0
    }

    #[view]
    public fun get_pool_total_stimulus_rewards(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_pool_total_stimulus_rewards_multi(
        arg0: vector<address>
    ): supra_framework::simple_map::SimpleMap<address, u64> {
        abort 0
    }

    #[view]
    public fun get_user_rewards_info(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (bool, u64, u64, u64, u64) {
        abort 0
    }

    public fun new_poel_pool(
        arg0: &signer,
        arg1: vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        arg2: address
    ) {
        abort 0
    }

    public fun update_poel_rewards(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64,
        arg4: bool
    ) {
        abort 0
    }

    public fun update_pool_rewards(
        arg0: &signer,
        arg1: &signer,
        arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg3: u64
    ) {
        abort 0
    }

}
