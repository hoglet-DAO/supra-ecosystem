/// Interface extracted from Supra mainnet ABI for `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885::migration`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_core::migration {

    friend hoglet_core::hoglet_core;

    struct MigrationEvent has drop, store {
        token_address: address,
        pool_address: address,
        quote_address: address,
        quote_for_amm: u64,
        tokens_for_lp: u64,
        migrator_address: address,
        timestamp: u64,
    }

    struct MigrationRewards has copy, drop, store {
        dev_reward: u64,
        staking_reward: u64,
        migrator_reward: u64,
    }

    public(friend) fun calculate_migration_mints(arg0: address, arg1: u64, arg2: u64, arg3: bool): (u64, hoglet_core::migration::MigrationRewards) {
        abort 0
    }

    public(friend) fun mint_and_distribute_rewards(arg0: address, arg1: &hoglet_core::migration::MigrationRewards, arg2: &signer, arg3: &0x88aea8365bb06baea79e29375b64b9684b033768ec45483ee23a506be66bbdd4::hodl_fa::PoolIdentifier, arg4: address, arg5: address, arg6: bool, arg7: address, arg8: address) {
        abort 0
    }

    public(friend) fun orchestrate_migration_to_amm(arg0: &signer, arg1: address, arg2: address, arg3: u64) {
        abort 0
    }

    public(friend) fun prepare_quote_for_migration(arg0: &mut supra_framework::fungible_asset::FungibleAsset, arg1: &signer, arg2: u64, arg3: address, arg4: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u64) {
        abort 0
    }

}
