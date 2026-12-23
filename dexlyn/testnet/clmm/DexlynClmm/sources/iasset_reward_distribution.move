/// Interface extracted from Supra mainnet ABI for `0xc3a610069fa7545cf14e266e849954bf385aca957bb489b1dc069a4baa29b502::iasset_reward_distribution`.
/// Signatures only; all function bodies abort.
module dexlyn_clmm::iasset_reward_distribution {

    struct PoolAssetAmount has copy, drop, store {
        asset_addr: address,
        amount: u64,
    }

    struct PoolRegisteredEvent has drop, store {
        pool_address: address,
        timestamp: u64,
    }

    struct PoolRewardState has key {
        reward_vault_signer_cap: supra_framework::account::SignerCapability,
        last_allocatable_rewards_epoch: u64,
        allocated_share: u128,
        asset_value_usd: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, u64>,
        position_rewards: supra_framework::table::Table<u64, dexlyn_clmm::iasset_reward_distribution::UserRewards>,
    }

    struct RewardsAccruedEvent has drop, store {
        pool_address: address,
        epoch: u64,
        timestamp: u64,
    }

    struct RewardsClaimedEvent has drop, store {
        pool_address: address,
        position_index: u64,
        user: address,
        amount: u64,
        timestamp: u64,
    }

    struct RewardsWithdrawnFromPoelEvent has drop, store {
        pool_address: address,
        timestamp: u64,
    }

    struct UserRewards has copy, drop, store {
        pending: u64,
        claimable: u64,
        last_accumulated_rewards_epoch: u64,
    }

    public entry fun claim_position_rewards(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun distribute_allocatable_rewards(
        arg0: address,
        arg1: vector<u64>
    ) {
        abort 0
    }

    public entry fun fetch_allocatable_rewards(
        arg0: address
    ) {
        abort 0
    }

    #[view]
    public fun get_allocatable_rewards_epoch(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_claimable_reward(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_pending_reward(
        arg0: address,
        arg1: u64
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_position_epoch(
        arg0: address,
        arg1: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_reward(
        arg0: address,
        arg1: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun get_reward_vault_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun is_pool_registered(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun preview_allocatable_rewards(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    public entry fun register_pool(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun withdraw_pool_rewards(
        arg0: address
    ) {
        abort 0
    }
}
