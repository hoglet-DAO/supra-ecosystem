/// Interface extracted from Supra mainnet ABI for `0x83e22cb3508f9fc8b7788be66a363b70b801764081565046c68ed92139b05f87::reward_store`.
/// Signatures only (not original source); all function bodies abort.
module deri::reward_store {

    struct ClaimReward has drop, store {
        user_address: vector<u8>,
        reward_amount: u64,
    }

    struct DepositReward has drop, store {
        user_address: vector<u8>,
        total_reward_amount: u64,
    }

    struct RewardStore has store {
        store: supra_framework::object::Object<supra_framework::fungible_asset::FungibleStore>,
        extend_ref: supra_framework::object::ExtendRef,
        reward: supra_framework::smart_table::SmartTable<vector<u8>, u64>,
    }

    struct RewardStores has key {
        stores: supra_framework::smart_table::SmartTable<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, deri::reward_store::RewardStore>,
    }

    public(friend) fun claim_reward(
        arg0: vector<u8>,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun create_reward_store(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ) {
        abort 0
    }

    public(friend) fun deposit_reward(
        arg0: vector<u8>,
        arg1: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    public(friend) fun fix_liquidation_reward_error_20250425(
        arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg1: vector<u8>,
        arg2: u64
    ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }
}
