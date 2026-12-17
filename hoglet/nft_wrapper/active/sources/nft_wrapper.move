/// Interface extracted from Supra mainnet ABI for `0x819e8ff531109139a3e392528bd692e1d78dbc47f80031c594ef3e40a9f8051b::nft_wrapper`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_wrap_v1_to_da::nft_wrapper {

    struct CollectionSyncedEvent has drop, store {
        v1_creator: address,
        v1_collection: supra_framework::string::String,
        v2_collection_addr: address,
        new_description: supra_framework::string::String,
        new_uri: supra_framework::string::String,
    }

    struct CollectionWrappedEvent has drop, store {
        v1_creator: address,
        v1_collection: supra_framework::string::String,
        v2_collection_addr: address,
        v2_collection_name: supra_framework::string::String,
    }

    struct UnwrapEvent has drop, store {
        user: address,
        v2_token_addr: address,
        v1_creator: address,
        v1_collection: supra_framework::string::String,
        v1_token_name: supra_framework::string::String,
        v1_property_version: u64,
    }

    struct WrapEvent has drop, store {
        user: address,
        v2_token_addr: address,
        v1_creator: address,
        v1_collection: supra_framework::string::String,
        v1_token_name: supra_framework::string::String,
        v1_property_version: u64,
    }

    struct WrappedCollectionMeta has key {
        v1_creator: address,
        v1_collection_name: supra_framework::string::String,
        mutator_ref: 0x4::collection::MutatorRef,
    }

    struct WrappedTokenProps has key {
        prop_mutator_ref: 0x4::property_map::MutatorRef,
    }

    struct WrapperConfig has key {
        treasury_cap: supra_framework::account::SignerCapability,
        wrapped_tokens: supra_framework::smart_table::SmartTable<address, 0x3::token::TokenId>,
        initiated_collections: supra_framework::smart_table::SmartTable<supra_framework::string::String, bool>,
        burn_refs: supra_framework::smart_table::SmartTable<address, 0x4::token::BurnRef>,
    }

    #[view]
    public fun get_vault_address(): (address) {
        abort 0
    }

    #[view]
    public fun get_wrapped_collection_address(arg0: address, arg1: supra_framework::string::String): (address) {
        abort 0
    }

    #[view]
    public fun get_wrapped_collection_info(arg0: address): (address, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_wrapped_token_info(arg0: address): (address, supra_framework::string::String, supra_framework::string::String, u64) {
        abort 0
    }

    #[view]
    public fun is_wrapped(arg0: address): (bool) {
        abort 0
    }

    public entry fun sync_collection_metadata(arg0: address, arg1: supra_framework::string::String) {
        abort 0
    }

    public entry fun unwrap_batch_entry(arg0: &signer, arg1: vector<supra_framework::object::Object<0x4::token::Token>>) {
        abort 0
    }

    public fun unwrap_da_to_v1(arg0: &signer, arg1: supra_framework::object::Object<0x4::token::Token>): (0x3::token::Token) {
        abort 0
    }

    public entry fun unwrap_entry(arg0: &signer, arg1: supra_framework::object::Object<0x4::token::Token>) {
        abort 0
    }

    public entry fun wrap_batch_entry(arg0: &signer, arg1: vector<address>, arg2: vector<supra_framework::string::String>, arg3: vector<supra_framework::string::String>, arg4: vector<u64>) {
        abort 0
    }

    public entry fun wrap_entry(arg0: &signer, arg1: address, arg2: supra_framework::string::String, arg3: supra_framework::string::String, arg4: u64) {
        abort 0
    }

    public fun wrap_v1_to_da(arg0: &signer, arg1: 0x3::token::Token): (supra_framework::object::Object<0x4::token::Token>) {
        abort 0
    }

}
