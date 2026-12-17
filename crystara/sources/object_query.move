/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::object_query`.
/// Signatures only (not original source); all function bodies abort.
module crystara::object_query {

    struct CollectionObjectMetadata has copy, drop {
        object_address: address,
        creator: address,
        name: supra_framework::string::String,
        description: supra_framework::string::String,
        uri: supra_framework::string::String,
        current_supply: u64,
        total_minted: u64,
        royalty_numerator: u64,
        royalty_denominator: u64,
        royalty_payee_address: address,
    }

    struct TokenObjectMetadata has copy, drop {
        object_address: address,
        owner: address,
        collection_address: supra_framework::option::Option<address>,
        collection_name: supra_framework::option::Option<supra_framework::string::String>,
        creator: supra_framework::option::Option<address>,
        name: supra_framework::string::String,
        description: supra_framework::string::String,
        uri: supra_framework::string::String,
        index: u64,
        royalty_numerator: u64,
        royalty_denominator: u64,
        royalty_payee_address: supra_framework::option::Option<address>,
    }

    #[view]
    public fun batch_query_collections(
        arg0: vector<address>
    ): vector<supra_framework::option::Option<crystara::object_query::CollectionObjectMetadata>> {
        abort 0
    }

    #[view]
    public fun batch_query_tokens(
        arg0: vector<address>
    ): vector<supra_framework::option::Option<crystara::object_query::TokenObjectMetadata>> {
        abort 0
    }

    #[view]
    public fun check_ownership(
        arg0: address,
        arg1: vector<address>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun check_token_existence(
        arg0: vector<address>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun query_token(
        arg0: address
    ): supra_framework::option::Option<crystara::object_query::TokenObjectMetadata> {
        abort 0
    }
}
