/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::token0x3_marketplace_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::token0x3_marketplace_v1 {

    struct Bid<phantom T0> has drop, store {
        price: u64,
        buyer: address,
        quantity: u64,
        timestamp: u64,
    }

    struct BuyerBids<phantom T0> has key {
        bids: supra_framework::table::Table<crystara::token0x3_marketplace_v1::ListingKey, crystara::token0x3_marketplace_v1::Bid<T0>>,
        escrow_signer_cap: supra_framework::account::SignerCapability,
    }

    struct BuyerCollectionBids<phantom T0> has key {
        collection_bids: supra_framework::table::Table<crystara::token0x3_marketplace_v1::CollectionBidKey, crystara::token0x3_marketplace_v1::CollectionBid<T0>>,
        escrow_signer_cap: supra_framework::account::SignerCapability,
    }

    struct BuyerRarityBids<phantom T0> has key {
        rarity_bids: supra_framework::table::Table<crystara::token0x3_marketplace_v1::RarityBidKey, crystara::token0x3_marketplace_v1::RarityBid<T0>>,
        escrow_signer_cap: supra_framework::account::SignerCapability,
    }

    struct CollectionBid<phantom T0> has drop, store {
        buyer: address,
        quantity: u64,
        timestamp: u64,
    }

    struct CollectionBidCancelledEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct CollectionBidEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct CollectionBidKey has copy, drop, store {
        creator: address,
        collection: supra_framework::string::String,
        price: u64,
    }

    struct Listing<phantom T0> has drop, store {
        price: u64,
        seller: address,
        quantity: u64,
        timestamp: u64,
    }

    struct ListingKey has copy, drop, store {
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
    }

    struct RarityBid<phantom T0> has drop, store {
        buyer: address,
        quantity: u64,
        timestamp: u64,
    }

    struct RarityBidCancelledEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        rarity: supra_framework::string::String,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct RarityBidEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        rarity: supra_framework::string::String,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct RarityBidKey has copy, drop, store {
        creator: address,
        collection: supra_framework::string::String,
        rarity: supra_framework::string::String,
        price: u64,
    }

    struct SellerStore<phantom T0> has key {
        listings: supra_framework::table::Table<crystara::token0x3_marketplace_v1::ListingKey, crystara::token0x3_marketplace_v1::Listing<T0>>,
        resource_signer_cap: supra_framework::account::SignerCapability,
    }

    struct TokenBidCancelledEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct TokenBidCancelledEventV2 has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        price: u64,
        timestamp: u64,
    }

    struct TokenBidEvent has drop, store {
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct TokenListedEvent has drop, store {
        seller: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct TokenPurchasedEvent has drop, store {
        seller: address,
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        royalty_amount: u64,
        marketplace_fee: u64,
        seller_amount: u64,
        timestamp: u64,
    }

    struct TokenPurchasedEventV2 has drop, store {
        seller: address,
        buyer: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        royalty_amount: u64,
        marketplace_fee: u64,
        seller_amount: u64,
        timestamp: u64,
        purchase_type: supra_framework::string::String,
    }

    struct TokenUnlistEvent has drop, store {
        seller: address,
        creator: address,
        collection: supra_framework::string::String,
        token_name: supra_framework::string::String,
        property_version: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    #[view]
    public fun are_bids_active<T0>(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun are_collection_bids_active<T0>(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<u64>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun are_rarity_bids_active<T0>(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun are_tokens_listed<T0>(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: vector<supra_framework::string::String>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<u64>
    ): vector<bool> {
        abort 0
    }

    public entry fun cancel_and_reoffer_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun cancel_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun cancel_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun cancel_listing<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun cancel_rarity_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun create_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: u64,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun create_rarity_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_rarity_bid<T0>(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_token_listing<T0>(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): (u64, u64) {
        abort 0
    }

    #[view]
    public fun has_rarity_bid<T0>(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): bool {
        abort 0
    }

    public entry fun initialize_buyer<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_collection_buyer<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_rarity_buyer<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun initialize_seller<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_bid_active<T0>(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_listed<T0>(
        arg0: address,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64
    ): bool {
        abort 0
    }

    public entry fun list_token<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun purchase_multiple_tokens<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<supra_framework::string::String>,
        arg5: vector<u64>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun purchase_token<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun sell_many_to_collection_bids<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<supra_framework::string::String>,
        arg5: vector<u64>,
        arg6: vector<u64>
    ) {
        abort 0
    }

    public entry fun sell_many_to_rarity_bids<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<supra_framework::string::String>,
        arg4: vector<supra_framework::string::String>,
        arg5: vector<u64>,
        arg6: vector<supra_framework::string::String>,
        arg7: vector<u64>
    ) {
        abort 0
    }

    public entry fun sell_to_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun sell_to_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: u64
    ) {
        abort 0
    }

    public entry fun sell_to_rarity_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: u64,
        arg6: supra_framework::string::String,
        arg7: u64
    ) {
        abort 0
    }

    #[view]
    public fun view_purchaseable_token<T0>(
        arg0: address,
        arg1: address,
        arg2: address,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: u64,
        arg6: u64
    ): (bool, u64, u64, u64, u64, vector<u8>) {
        abort 0
    }
}
