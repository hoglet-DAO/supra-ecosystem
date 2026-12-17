/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::token0x4_marketplace_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::token0x4_marketplace_v1 {

    struct Bid<phantom T0> has drop, store {
        price: u64,
        buyer: address,
        timestamp: u64,
    }

    struct BuyerBids<phantom T0> has key {
        bids: supra_framework::table::Table<address, crystara::token0x4_marketplace_v1::Bid<T0>>,
        escrow_signer_cap: supra_framework::account::SignerCapability,
    }

    struct BuyerCollectionBids<phantom T0> has key {
        collection_bids: supra_framework::table::Table<crystara::token0x4_marketplace_v1::CollectionBidKey, crystara::token0x4_marketplace_v1::CollectionBid<T0>>,
        escrow_signer_cap: supra_framework::account::SignerCapability,
    }

    struct CollectionBid<phantom T0> has drop, store {
        buyer: address,
        quantity: u64,
        timestamp: u64,
    }

    struct CollectionBidKey has copy, drop, store {
        collection_addr: address,
        price: u64,
    }

    struct Listing<phantom T0> has drop, store {
        price: u64,
        seller: address,
        timestamp: u64,
    }

    struct ObjectBidCancelledEvent has drop, store {
        buyer: address,
        object_address: address,
        coin_type: supra_framework::string::String,
        timestamp: u64,
    }

    struct ObjectBidCancelledEventV2 has drop, store {
        buyer: address,
        object_address: address,
        coin_type: supra_framework::string::String,
        price: u64,
        timestamp: u64,
    }

    struct ObjectBidEvent has drop, store {
        buyer: address,
        object_address: address,
        price: u64,
        coin_type: supra_framework::string::String,
        timestamp: u64,
    }

    struct ObjectCollectionBidCancelledEvent has drop, store {
        buyer: address,
        collection_addr: address,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct ObjectCollectionBidEvent has drop, store {
        buyer: address,
        collection_addr: address,
        price: u64,
        coin_type: supra_framework::string::String,
        quantity: u64,
        timestamp: u64,
    }

    struct ObjectListedEvent has drop, store {
        seller: address,
        object_address: address,
        price: u64,
        coin_type: supra_framework::string::String,
        timestamp: u64,
    }

    struct ObjectPurchasedEvent has drop, store {
        seller: address,
        buyer: address,
        object_address: address,
        price: u64,
        coin_type: supra_framework::string::String,
        royalty_amount: u64,
        marketplace_fee: u64,
        seller_amount: u64,
        timestamp: u64,
    }

    struct ObjectPurchasedEventV2 has drop, store {
        seller: address,
        buyer: address,
        object_address: address,
        collection_addr: address,
        price: u64,
        coin_type: supra_framework::string::String,
        royalty_amount: u64,
        marketplace_fee: u64,
        seller_amount: u64,
        timestamp: u64,
        purchase_type: supra_framework::string::String,
    }

    struct ObjectUnlistEvent has drop, store {
        seller: address,
        object_address: address,
        coin_type: supra_framework::string::String,
        timestamp: u64,
    }

    struct SellerStore<phantom T0> has key {
        listings: supra_framework::table::Table<address, crystara::token0x4_marketplace_v1::Listing<T0>>,
        resource_signer_cap: supra_framework::account::SignerCapability,
    }

    public entry fun accept_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun are_bids_active<T0>(
        arg0: vector<address>,
        arg1: vector<address>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun are_collection_bids_active<T0>(
        arg0: vector<address>,
        arg1: vector<address>,
        arg2: vector<u64>
    ): vector<bool> {
        abort 0
    }

    #[view]
    public fun are_tokens_listed<T0>(
        arg0: vector<address>,
        arg1: vector<address>
    ): vector<bool> {
        abort 0
    }

    public entry fun buy<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun buy_multiple<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun cancel_and_reoffer_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun cancel_bid<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun cancel_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun create_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_bid<T0>(
        arg0: address,
        arg1: address
    ): (u64, address, u64) {
        abort 0
    }

    #[view]
    public fun get_collection_bid<T0>(
        arg0: address,
        arg1: address,
        arg2: u64
    ): (address, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_listing<T0>(
        arg0: address,
        arg1: address
    ): (u64, address, u64) {
        abort 0
    }

    #[view]
    public fun has_collection_bid<T0>(
        arg0: address,
        arg1: address,
        arg2: u64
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

    public entry fun initialize_seller<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_bid_active<T0>(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_listed<T0>(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public entry fun list<T0>(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun sell_many_to_collection_bids<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public entry fun sell_to_collection_bid<T0>(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun unlist<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
