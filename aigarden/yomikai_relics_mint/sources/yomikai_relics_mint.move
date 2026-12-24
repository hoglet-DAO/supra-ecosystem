/// Interface extracted from Supra mainnet ABI for `0x185748fca8e878ad8ec221ad07519c6941261c89ed601706e308ec0fd4d65503::YomikaiRelicsMint`.
/// Signatures only (not original source); all function bodies abort.
module yomikai_relics_mint::YomikaiRelicsMint {

    struct AdminTransferEvent has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct BidAcceptedEvent has drop, store {
        bid_addr: address,
        token_addr: address,
        seller: address,
        bidder: address,
        amount_u64: u64,
        royalty_paid_u64: u64,
        accepted_at: u64,
        collection_name: supra_framework::string::String,
    }

    struct BidBook has key {
        by_key: supra_framework::table::Table<yomikai_relics_mint::YomikaiRelicsMint::BidKey, address>,
        by_token: supra_framework::table::Table<address, vector<address>>,
    }

    struct BidCancelledEvent has drop, store {
        bid_addr: address,
        token_addr: address,
        bidder: address,
        amount_u64: u64,
        cancelled_at: u64,
        collection_name: supra_framework::string::String,
    }

    struct BidKey has copy, drop, store {
        token_addr: address,
        bidder: address,
    }

    struct BidPlacedEvent has drop, store {
        bid_addr: address,
        token_addr: address,
        bidder: address,
        amount_u64: u64,
        created_at: u64,
        collection_name: supra_framework::string::String,
    }

    struct BurnEvent has drop, store {
        burner: address,
        token_name: supra_framework::string::String,
        token_addr: address,
        collection_name: supra_framework::string::String,
    }

    struct Config has key {
        admin: address,
        authorized_minter: address,
        paused: bool,
        minted: u64,
        price: u64,
        royalty_numerator: u64,
        royalty_denominator: u64,
        royalty_payee: address,
        collection: supra_framework::object::Object<0x4::collection::Collection>,
    }

    struct FreeMintCoupons has key {
        remaining: supra_framework::table::Table<address, u64>,
    }

    struct GlobalEvents has key {
        mint_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::MintEvent>,
        burn_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::BurnEvent>,
        transfer_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::TransferEvent>,
        listing_created_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::ListingCreatedEvent>,
        listing_cancelled_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::ListingCancelledEvent>,
        listing_sold_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::ListingSoldEvent>,
        bid_placed_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::BidPlacedEvent>,
        bid_cancelled_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::BidCancelledEvent>,
        bid_accepted_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::BidAcceptedEvent>,
        pause_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::PauseEvent>,
        admin_transfer_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::AdminTransferEvent>,
        price_update_events: supra_framework::event::EventHandle<yomikai_relics_mint::YomikaiRelicsMint::PriceUpdateEvent>,
    }

    struct ListingCancelledEvent has drop, store {
        listing_addr: address,
        seller: address,
        token_addr: address,
        cancelled_at: u64,
        collection_name: supra_framework::string::String,
    }

    struct ListingCreatedEvent has drop, store {
        listing_addr: address,
        seller: address,
        token_addr: address,
        price_u64: u64,
        created_at: u64,
        collection_name: supra_framework::string::String,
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
    }

    struct MarketBid has key {
        token_addr: address,
        bidder: address,
        amount_u64: u64,
        created_at: u64,
        coins: supra_framework::coin::Coin<supra_framework::supra_coin::SupraCoin>,
        delete_ref: supra_framework::object::DeleteRef,
    }

    struct MarketListing has key {
        token_addr: address,
        seller: address,
        price_u64: u64,
        created_at: u64,
        delete_ref: supra_framework::object::DeleteRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct MintEvent has drop, store {
        minter: address,
        edition: u64,
        token_name: supra_framework::string::String,
        token_uri: supra_framework::string::String,
        collection_name: supra_framework::string::String,
    }

    struct MintTracker has key {
        count: u64,
    }

    struct PauseEvent has drop, store {
        paused: bool,
    }

    struct PaymentConfig has key {
        payees: vector<address>,
        percentages: vector<u64>,
    }

    struct PriceUpdateEvent has drop, store {
        new_price: u64,
    }

    struct Reservation has drop, store {
        buyer: address,
        paid: u64,
        edition: u64,
        created_at: u64,
        consumed: bool,
        token_desc: supra_framework::string::String,
    }

    struct Reservations has key {
        by_id: supra_framework::table::Table<u64, yomikai_relics_mint::YomikaiRelicsMint::Reservation>,
        next_id: u64,
        latest_by_addr: supra_framework::table::Table<address, u64>,
    }

    struct ResourceInfo has key {
        signer_cap: supra_framework::account::SignerCapability,
        signer_address: address,
    }

    struct TokenAddresses has key {
        addresses: supra_framework::table::Table<supra_framework::string::String, address>,
    }

    struct TokenBurnRefs has key {
        burn_refs: supra_framework::table::Table<address, 0x4::token::BurnRef>,
    }

    struct TokenEditions has key {
        by_edition: supra_framework::table::Table<u64, address>,
    }

    struct TransferEvent has drop, store {
        from: address,
        to: address,
        token_name: supra_framework::string::String,
        collection_name: supra_framework::string::String,
    }

    struct Whitelist has key {
        addresses: supra_framework::table::Table<address, bool>,
    }

    public entry fun accept_bid(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    #[view]
    public fun active_bid_by_bidder_for_token(
        arg0: address,
        arg1: address
    ): (bool, address, u64) {
        abort 0
    }

    #[view]
    public fun active_listing_addr_for_token_addr(
        arg0: address
    ): supra_framework::option::Option<address> {
        abort 0
    }

    #[view]
    public fun active_listing_addr_for_token_name(
        arg0: supra_framework::string::String
    ): supra_framework::option::Option<address> {
        abort 0
    }

    public entry fun add_to_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun admin_address(
    ): address {
        abort 0
    }

    #[view]
    public fun authorized_minter(
    ): address {
        abort 0
    }

    public entry fun burn_nft(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun cancel_bid(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun collection_address(
    ): address {
        abort 0
    }

    #[view]
    public fun contract_version(
    ): supra_framework::string::String {
        abort 0
    }

    #[view]
    public fun current_price(
    ): u64 {
        abort 0
    }

    public entry fun force_skip(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun free_mints_remaining(
        arg0: address
    ): u64 {
        abort 0
    }

    public entry fun fulfill_reservation(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String
    ) {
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
    public fun get_reservation(
        arg0: u64
    ): (address, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun get_token_address_by_edition(
        arg0: u64
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_address_by_name(
        arg0: supra_framework::string::String
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_owner(
        arg0: supra_framework::string::String
    ): address {
        abort 0
    }

    #[view]
    public fun highest_active_bid_for_token(
        arg0: address
    ): (bool, address, address, u64) {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_initialized(
    ): bool {
        abort 0
    }

    #[view]
    public fun is_listing_addr(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_paused(
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_listed(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_whitelisted_addr(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun latest_pending_reservation(
        arg0: address
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    #[view]
    public fun latest_pending_reservation_edition(
        arg0: address
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    #[view]
    public fun latest_pending_reservation_is_free(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun latest_pending_reservation_paid(
        arg0: address
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    public entry fun market_admin_rescue_listing(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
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

    public entry fun market_list_by_name(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: u64
    ) {
        abort 0
    }

    #[view]
    public fun max_supply(
    ): u64 {
        abort 0
    }

    public entry fun mint_nft(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: bool
    ) {
        abort 0
    }

    #[view]
    public fun mints_by_wallet(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun next_free_edition(
    ): u64 {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun place_bid(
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

    public entry fun remove_from_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun reservation_edition(
        arg0: u64
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    public entry fun reserve_free_mint(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun reserve_mint(
        arg0: &signer,
        arg1: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun resume(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun royalty_info(
    ): (u64, u64, address) {
        abort 0
    }

    public entry fun set_authorized_minter(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_free_mint_allowance(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_payment_config(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_price(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    #[view]
    public fun total_minted(
    ): u64 {
        abort 0
    }

    public entry fun transfer_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun transfer_nft(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun withdraw(
        arg0: &signer,
        arg1: address,
        arg2: u64
    ) {
        abort 0
    }
}
