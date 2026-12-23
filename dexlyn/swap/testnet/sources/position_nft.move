/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::position_nft`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::position_nft {

    struct CollectionController has key {
        mutator_ref: 0x4::collection::MutatorRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct CreateCollectionEvent has drop, store {
        creator: address,
        collection_name: std::string::String,
        pool_address: address,
        collection_address: address,
        timestamp: u64,
    }

    struct NFTBurnEvent has drop, store {
        creator: address,
        owner: address,
        token_address: address,
        pool_address: address,
        position_index: u64,
        timestamp: u64,
    }

    struct NFTDetails has copy, drop, store {
        pool_address: address,
        position_index: u64,
        tick_lower: u64,
        tick_upper: u64,
        liquidity: u128,
    }

    struct NFTMintEvent has drop, store {
        creator: address,
        receiver: address,
        token_address: address,
        pool_address: address,
        position_index: u64,
        tick_lower: u64,
        tick_upper: u64,
        timestamp: u64,
    }

    struct PositionNFTObjectController has key {
        mutator_ref: 0x4::token::MutatorRef,
        burn_ref: 0x4::token::BurnRef,
        extend_ref: supra_framework::object::ExtendRef,
        property_mutator_ref: 0x4::property_map::MutatorRef,
    }

    public(friend) fun burn_by_collection_and_index(
        arg0: &signer,
        arg1: address,
        arg2: std::string::String,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    #[view]
    public fun collection_name(
        arg0: u64,
        arg1: address,
        arg2: address
    ): std::string::String {
        abort 0
    }

    public fun create_collection(
        arg0: &signer,
        arg1: u64,
        arg2: std::string::String,
        arg3: std::string::String,
        arg4: std::option::Option<0x4::royalty::Royalty>,
        arg5: address,
        arg6: address
    ): std::string::String {
        abort 0
    }

    #[view]
    public fun get_nft_details(
        arg0: vector<address>
    ): vector<dexlyn_swap::position_nft::NFTDetails> {
        abort 0
    }

    public fun get_nft_details_struct(
        arg0: &dexlyn_swap::position_nft::NFTDetails
    ): (address, u64, u64, u64, u128) {
        abort 0
    }

    #[view]
    public fun is_position_nft_owner(
        arg0: address,
        arg1: address,
        arg2: std::string::String,
        arg3: u64,
        arg4: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun is_valid_nft(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public(friend) fun mint(
        arg0: &signer,
        arg1: &signer,
        arg2: u64,
        arg3: u64,
        arg4: std::string::String,
        arg5: std::string::String,
        arg6: u64,
        arg7: u64,
        arg8: u128,
        arg9: address,
        arg10: address,
        arg11: std::option::Option<0x4::royalty::Royalty>
    ) {
        abort 0
    }

    public fun mutate_collection_uri(
        arg0: &signer,
        arg1: std::string::String,
        arg2: std::string::String
    ) {
        abort 0
    }

    #[view]
    public fun position_name(
        arg0: u64,
        arg1: u64
    ): std::string::String {
        abort 0
    }

    public(friend) fun update_liquidity(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: u64,
        arg4: u128
    ) {
        abort 0
    }

}
