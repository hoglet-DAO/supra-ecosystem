/// Interface extracted from Supra mainnet ABI for `0xc0c0ea9b2c001c7807c19ef41017ab1c9974ed5ec494e5e5b18cb14d848ce13b::FracturedEchoMint`.
/// Signatures only (not original source); all function bodies abort.
module fractured_echo_mint::FracturedEchoMint {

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
        paused: bool,
        minted: u64,
        royalty_numerator: u64,
        royalty_denominator: u64,
        royalty_payee: address,
        collection: supra_framework::object::Object<0x4::collection::Collection>,
    }

    struct GlobalEvents has key {
        mint_events: supra_framework::event::EventHandle<fractured_echo_mint::FracturedEchoMint::MintEvent>,
        burn_events: supra_framework::event::EventHandle<fractured_echo_mint::FracturedEchoMint::BurnEvent>,
        transfer_events: supra_framework::event::EventHandle<fractured_echo_mint::FracturedEchoMint::TransferEvent>,
        pause_events: supra_framework::event::EventHandle<fractured_echo_mint::FracturedEchoMint::PauseEvent>,
        admin_transfer_events: supra_framework::event::EventHandle<fractured_echo_mint::FracturedEchoMint::AdminTransferEvent>,
    }

    struct MetadataRegistry has key {
        hashes: supra_framework::table::Table<address, supra_framework::string::String>,
    }

    struct MintEvent has drop, store {
        minter: address,
        edition: u64,
        token_name: supra_framework::string::String,
        token_uri: supra_framework::string::String,
        collection_name: supra_framework::string::String,
    }

    struct PauseEvent has drop, store {
        paused: bool,
    }

    struct ResourceInfo has key {
        signer_cap: supra_framework::account::SignerCapability,
        signer_address: address,
    }

    struct TokenAddressIndex has key {
        by_index: supra_framework::table::Table<u64, address>,
    }

    struct TokenAddresses has key {
        addresses: supra_framework::table::Table<supra_framework::string::String, address>,
    }

    struct TokenBurnRefs has key {
        burn_refs: supra_framework::table::Table<address, 0x4::token::BurnRef>,
    }

    struct TransferEvent has drop, store {
        from: address,
        to: address,
        token_name: supra_framework::string::String,
        collection_name: supra_framework::string::String,
    }

    struct TransferLog has key {
        owners_by_token: supra_framework::table::Table<supra_framework::string::String, vector<address>>,
    }

    #[view]
    public fun admin_address(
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
    public fun collection_info(
    ): (supra_framework::string::String, u64, u64) {
        abort 0
    }

    #[view]
    public fun edition_exists(
        arg0: u64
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
    public fun get_token_address_list(
    ): vector<address> {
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
    public fun get_transfer_log(
        arg0: supra_framework::string::String
    ): vector<address> {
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

    public entry fun mint_to(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String
    ) {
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
}
