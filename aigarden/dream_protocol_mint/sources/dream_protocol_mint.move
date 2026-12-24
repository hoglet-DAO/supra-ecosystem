/// Interface extracted from Supra mainnet ABI for `0x6d30bcc06fe94c524236f2870072df07f399253f6628057fc4dd38e8f8d3b5b7::DreamProtocolMint`.
/// Signatures only (not original source); all function bodies abort.
module dream_protocol_mint::DreamProtocolMint {

    struct AdminTransferEvent has drop, store {
        old_admin: address,
        new_admin: address,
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

    struct GlobalEvents has key {
        mint_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::MintEvent>,
        burn_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::BurnEvent>,
        transfer_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::TransferEvent>,
        pause_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::PauseEvent>,
        admin_transfer_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::AdminTransferEvent>,
        price_update_events: supra_framework::event::EventHandle<dream_protocol_mint::DreamProtocolMint::PriceUpdateEvent>,
    }

    struct MintEvent has drop, store {
        minter: address,
        edition: u64,
        token_name: supra_framework::string::String,
        token_uri: supra_framework::string::String,
        collection_name: supra_framework::string::String,
    }

    struct MintProofChallenge has copy, drop, store {
        caller: address,
        quantity: u64,
        nonce: u64,
        expiry: u64,
    }

    struct MintProofConfig has key {
        nonces: supra_framework::table::Table<u64, bool>,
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
        created_at: u64,
        consumed: bool,
        token_desc: supra_framework::string::String,
    }

    struct Reservations has key {
        by_id: supra_framework::table::Table<u64, dream_protocol_mint::DreamProtocolMint::Reservation>,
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

    struct TokenNames has key {
        names: supra_framework::table::Table<supra_framework::string::String, bool>,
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

    public entry fun admin_mint_via_ui(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ) {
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

    public entry fun fulfill_reservation(
        arg0: &signer,
        arg1: u64,
        arg2: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun get_token_address_by_name(
        arg0: supra_framework::string::String
    ): address {
        abort 0
    }

    #[view]
    public fun get_token_metadata(
        arg0: supra_framework::string::String
    ): (supra_framework::string::String, supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_token_owner(
        arg0: supra_framework::string::String
    ): address {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_paused(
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

    public entry fun mint_nft(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun mint_nft_with_proof(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: address,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: vector<u8>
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

    public entry fun remove_from_whitelist(
        arg0: &signer,
        arg1: address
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
