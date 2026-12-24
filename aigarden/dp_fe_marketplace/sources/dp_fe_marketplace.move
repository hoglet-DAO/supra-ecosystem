/// Interface extracted from Supra mainnet ABI for `0xfb494d5588b67f074e52c4edbd68cf608e6439768675072ba7950058c5941634::DPFEMarketplace`.
/// Signatures only (not original source); all function bodies abort.
module dp_fe_marketplace::DPFEMarketplace {

    struct GlobalEvents has key {
        listing_created_events: supra_framework::event::EventHandle<dp_fe_marketplace::DPFEMarketplace::ListingCreatedEvent>,
        listing_cancelled_events: supra_framework::event::EventHandle<dp_fe_marketplace::DPFEMarketplace::ListingCancelledEvent>,
        listing_sold_events: supra_framework::event::EventHandle<dp_fe_marketplace::DPFEMarketplace::ListingSoldEvent>,
    }

    struct ListingCancelledEvent has drop, store {
        listing_addr: address,
        seller: address,
        token_addr: address,
        cancelled_at: u64,
        collection_name: supra_framework::string::String,
        collection_addr: address,
    }

    struct ListingCreatedEvent has drop, store {
        listing_addr: address,
        seller: address,
        token_addr: address,
        price_u64: u64,
        created_at: u64,
        collection_name: supra_framework::string::String,
        collection_addr: address,
    }

    struct ListingSoldEvent has drop, store {
        listing_addr: address,
        seller: address,
        buyer: address,
        token_addr: address,
        price_u64: u64,
        royalty_paid_u64: u64,
        sold_at: u64,
        collection_name: supra_framework::string::String,
        collection_addr: address,
    }

    struct MarketListing has key {
        token_addr: address,
        seller: address,
        price_u64: u64,
        created_at: u64,
        delete_ref: supra_framework::object::DeleteRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    #[view]
    public fun active_listing_addr_for_token_addr(
        arg0: address
    ): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun get_listing_details(
        arg0: address
    ): (address, address, u64, u64, address, bool) {
        abort 0
    }

    #[view]
    public fun get_listing_info(
        arg0: address
    ): (address, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_listing_addr(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_listed(
        arg0: address
    ): bool {
        abort 0
    }

    public entry fun market_buy(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun market_cancel(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun market_list(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun quote_purchase(
        arg0: address
    ): (u64, u64, u64, address) {
        abort 0
    }
}
