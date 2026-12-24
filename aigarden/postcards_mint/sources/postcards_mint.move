/// Interface extracted from Supra mainnet ABI for `0x43b5b27e268cbf24116d96f483077a7be9e0b8b674b88c6e16efa50c077b4f55::PostcardsMint`.
/// Signatures only (not original source); all function bodies abort.
module postcards_mint::PostcardsMint {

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
        mint_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::MintEvent>,
        burn_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::BurnEvent>,
        transfer_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::TransferEvent>,
        pause_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::PauseEvent>,
        admin_transfer_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::AdminTransferEvent>,
        price_update_events: supra_framework::event::EventHandle<postcards_mint::PostcardsMint::PriceUpdateEvent>,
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

    struct PostcardInfo has drop, store {
        sender: address,
        recipient: address,
        location: supra_framework::string::String,
        is_public: bool,
        content_hash: vector<u8>,
        nonce: supra_framework::option::Option<vector<u8>>,
        key_commitment: supra_framework::option::Option<vector<u8>>,
        created_at: u64,
        reply_to: supra_framework::option::Option<address>,
    }

    struct Postcards has key {
        by_token: supra_framework::table::Table<address, postcards_mint::PostcardsMint::PostcardInfo>,
    }

    struct PriceUpdateEvent has drop, store {
        new_price: u64,
    }

    struct Reservation has drop, store {
        sender: address,
        is_public: bool,
        paid: u64,
        created_at: u64,
        consumed: bool,
    }

    struct Reservations has key {
        by_id: supra_framework::table::Table<u64, postcards_mint::PostcardsMint::Reservation>,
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
        arg2: address,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: vector<u8>,
        arg6: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_postcard_info(
        arg0: address
    ): postcards_mint::PostcardsMint::PostcardInfo {
        abort 0
    }

    #[view]
    public fun get_postcard_info_by_name(
        arg0: supra_framework::string::String
    ): postcards_mint::PostcardsMint::PostcardInfo {
        abort 0
    }

    #[view]
    public fun get_postcard_visibility(
        arg0: address
    ): bool {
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

    #[view]
    public fun has_access(
        arg0: address,
        arg1: address
    ): bool {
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
    public fun latest_pending_reservation(
        arg0: address
    ): supra_framework::option::Option<u64> {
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

    #[view]
    public fun next_mint_index(
    ): u64 {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun reserve_postcard(
        arg0: &signer,
        arg1: bool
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
