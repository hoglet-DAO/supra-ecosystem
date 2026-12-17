/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::wrapped_token_deployer`.
/// Signatures only; all function bodies abort.
module dfmm_framework::wrapped_token_deployer {

    struct ManagedFungibleAsset has key {
        mint_ref: supra_framework::fungible_asset::MintRef,
        transfer_ref: supra_framework::fungible_asset::TransferRef,
        burn_ref: supra_framework::fungible_asset::BurnRef,
    }

    struct MinterCapClaimedEvent has drop, store {
        minter_addr: address,
        wrapped_token_addr: address,
    }

    struct MinterCapRemovedEvent has drop, store {
        minter_addr: address,
    }

    struct MinterCapability has drop, key {
        wrapped_token_addresses: vector<address>,
    }

    struct MinterIdentifierInfo has drop {
        token_addr: address,
        minter_addr: address,
    }

    struct MinterRemovedFromWhitelistEvent has drop, store {
        minter_addr: address,
        wrapped_token_addr: address,
    }

    struct MinterWhitelistedEvent has drop, store {
        minter_addr: address,
        wrapped_token_addr: address,
    }

    struct OriginTokenInfo has drop {
        chain_id: u64,
        token_addr: vector<u8>,
    }

    struct TokenListingUpdateEvent has drop, store {
        token_identifier: vector<u8>,
        wrapped_token_addr: address,
        action_type: u8,
    }

    struct TokenRemovedFromMinterCapEvent has drop, store {
        minter_addr: address,
        wrapped_token_addr: address,
    }

    struct WrappedTokenBurnedEvent has drop, store {
        amount: u64,
        burner_addr: address,
        wrapped_token_addr: address,
        token_identifier: vector<u8>,
    }

    struct WrappedTokenDeployerPauseEvent has drop, store {
        is_paused: bool,
    }

    struct WrappedTokenMintedEvent has drop, store {
        amount: u64,
        minter_addr: address,
        wrapped_token_addr: address,
    }

    struct WrappedTokenOrigin has copy, drop, store {
        chain_id: u64,
        token_addr: vector<u8>,
    }

    struct WrappedTokenRegisterEvent has drop, store {
        decimals: u8,
        name: supra_framework::string::String,
        symbol: supra_framework::string::String,
        icon_uri: supra_framework::string::String,
        project_uri: supra_framework::string::String,
        wrapped_token_addr: address,
        token_identifier: vector<u8>,
    }

    struct WrappedTokensState has key {
        is_paused: bool,
        admin_addr: address,
        wrapped_tokens_signer_capability: supra_framework::account::SignerCapability,
        whitelisted_minter_identifiers: supra_framework::smart_table::SmartTable<address, vector<address>>,
        token_wrappers_map: supra_framework::smart_table::SmartTable<vector<u8>, dfmm_framework::wrapped_token_deployer::WrapperInfo>,
    }

    struct WrapperInfo has copy, store {
        token_origin_chain_id: u64,
        wrapped_token_addr: address,
        is_listed: bool,
        token_origin_addr: vector<u8>,
    }

    public fun burn_wrapped_token(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public fun claim_minter_capability_for_token(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_wrapped_token(
        arg0: &signer,
        arg1: u8,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: u64,
        arg7: vector<u8>
    ) {
        abort 0
    }

    public entry fun delist_wrapped_token(
        arg0: &signer,
        arg1: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun generate_token_identifier_hash(
        arg0: u64,
        arg1: vector<u8>
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun generate_whitelist_identifier_hash(
        arg0: address,
        arg1: address
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun generate_wrapped_token_deployer_address(): address {
        abort 0
    }

    #[view]
    public fun get_admin_address(): address {
        abort 0
    }

    #[view]
    public fun get_minter_capabilities(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun get_origin_token_info(
        arg0: vector<u8>
    ): dfmm_framework::wrapped_token_deployer::WrappedTokenOrigin {
        abort 0
    }

    #[view]
    public fun get_token_identifiers(): vector<vector<u8>> {
        abort 0
    }

    #[view]
    public fun get_wrapped_token_address(
        arg0: vector<u8>
    ): address {
        abort 0
    }

    #[view]
    public fun is_minter_whitelisted(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_active(
        arg0: vector<u8>
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_registered(
        arg0: vector<u8>
    ): bool {
        abort 0
    }

    #[view]
    public fun is_wrapped_tokens_deployer_paused(): bool {
        abort 0
    }

    public fun mint_wrapped_token(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: u64
    ): (supra_framework::fungible_asset::FungibleAsset, supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    public entry fun remove_minter_capability(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_whitelisted_minter(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun remove_wrapped_token_from_minter_cap(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_wrapped_token_deployer_pause_state(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun whitelist_minter_for_token(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

}
