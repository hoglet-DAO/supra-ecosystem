/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::factory`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::factory {

    struct CreatePoolEvent has drop, store {
        creator: address,
        pool_address: address,
        position_collection_name: std::string::String,
        asset_a_address: address,
        asset_b_address: address,
        tick_spacing: u64,
        timestamp: u64,
        init_sqrt_price: u128,
    }

    struct PoolId has copy, drop, store {
        asset_a_address: address,
        asset_b_address: address,
        tick_spacing: u64,
    }

    struct PoolOwner has key {
        signer_capability: supra_framework::account::SignerCapability,
    }

    struct Pools has key {
        data: supra_framework::table::Table<dexlyn_swap::factory::PoolId, address>,
        index: u64,
    }

    public fun create_pool(
        arg0: &signer,
        arg1: u64,
        arg2: u128,
        arg3: std::string::String,
        arg4: address,
        arg5: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_pool(
        arg0: u64,
        arg1: address,
        arg2: address
    ): std::option::Option<address> {
        abort 0
    }

}
