/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::crystara_blindbox_v1`.
/// Signatures only (not original source); all function bodies abort.
module crystara::crystara_blindbox_v1 {

    struct ClientExample has store {
        dummy_field: bool,
    }

    struct DirectPurchaseEvent has drop, store {
        buyer: address,
        creator: address,
        collection_name: supra_framework::string::String,
        token_name: supra_framework::string::String,
        rarity: supra_framework::string::String,
        price: u64,
        price_coinType: supra_framework::string::String,
        timestamp: u64,
    }

    struct EscrowAccountCreatedEvent has drop, store {
        owner_address: address,
        escrow_address: address,
        timestamp: u64,
    }

    struct FixedPriceListing<phantom T0> has store, key {
        price: u64,
    }

    struct Lootbox has store {
        creator: address,
        collectionName: supra_framework::string::String,
        collection_resource_address: address,
        collection_resource_signer_cap: supra_framework::account::SignerCapability,
        rarities: supra_framework::table::Table<supra_framework::string::String, u64>,
        rarities_showItemWhenRoll: supra_framework::table::Table<supra_framework::string::String, bool>,
        rarity_keys: vector<supra_framework::string::String>,
        stock: u64,
        maxRolls: u64,
        rolled: u64,
        whitelistMode: bool,
        allow_mintList: supra_framework::table::Table<address, u64>,
        priceResourceAddress: address,
        tokensInLootbox: vector<supra_framework::string::String>,
        token_rarity_mapping: supra_framework::table::Table<supra_framework::string::String, supra_framework::string::String>,
        automatically_whitelist_mode_at_time: u64,
        automatically_active_at_time: u64,
        is_active: bool,
        mutable_if_active: bool,
        requiresKey: bool,
        keysCollectionName: supra_framework::string::String,
        price_modifies_when_lack_of_certain_rarity: bool,
        rarities_price_modifier_if_sold_out: supra_framework::table::Table<supra_framework::string::String, u64>,
    }

    struct LootboxCreatedEvent has copy, drop, store {
        creator: address,
        collection_management_resource_address: address,
        collection_name: vector<u8>,
        collection_description: vector<u8>,
        collection_uri: vector<u8>,
        price: u64,
        price_coinType: supra_framework::string::String,
        max_stock: u64,
        initial_stock: u64,
        is_active: bool,
        is_whitelist_mode: bool,
        auto_trigger_whitelist_time: u64,
        auto_trigger_active_time: u64,
        timestamp: u64,
    }

    struct LootboxDistributionHandler has store {
        creator: address,
        collection_name: supra_framework::string::String,
        avail_tokens_in_rarity: supra_framework::table::Table<supra_framework::string::String, vector<supra_framework::string::String>>,
    }

    struct LootboxDistributionHandlers has key {
        distribution_handlers: supra_framework::table::Table<supra_framework::string::String, crystara::crystara_blindbox_v1::LootboxDistributionHandler>,
    }

    struct LootboxExtension has store {
        creator: address,
        collectionName: supra_framework::string::String,
        extended_strings: supra_framework::table::Table<supra_framework::string::String, supra_framework::string::String>,
        extended_bools: supra_framework::table::Table<supra_framework::string::String, bool>,
        extended_u64: supra_framework::table::Table<supra_framework::string::String, u64>,
        extended_u256: supra_framework::table::Table<supra_framework::string::String, u256>,
    }

    struct LootboxExtensionUpdatedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        updated_strings: vector<supra_framework::string::String>,
        updated_bools: vector<supra_framework::string::String>,
        updated_u64s: vector<supra_framework::string::String>,
        updated_u256s: vector<supra_framework::string::String>,
        timestamp: u64,
    }

    struct LootboxExtensionUpdatedEventV2 has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        updated_key_type: supra_framework::string::String,
        updated_key: supra_framework::string::String,
        updated_value: supra_framework::string::String,
        timestamp: u64,
    }

    struct LootboxExtensions has key {
        extensions: supra_framework::table::Table<supra_framework::string::String, crystara::crystara_blindbox_v1::LootboxExtension>,
    }

    struct LootboxPurchaseInitiatedEvent has drop, store {
        buyer: address,
        creator: address,
        collection_name: supra_framework::string::String,
        quantity: u64,
        nonce: u64,
        timestamp: u64,
        price: u64,
        price_coinType: supra_framework::string::String,
    }

    struct LootboxRewardDistributedEvent has drop, store {
        nonce: u64,
        buyer: address,
        creator: address,
        collection_name: supra_framework::string::String,
        selected_token: supra_framework::string::String,
        selected_rarity: supra_framework::string::String,
        random_number: u256,
        timestamp: u64,
    }

    struct LootboxStatusUpdatedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        is_active: bool,
        is_whitelist_mode: bool,
        auto_trigger_whitelist_time: u64,
        auto_trigger_active_time: u64,
        timestamp: u64,
    }

    struct Lootboxes has key {
        lootbox_table: supra_framework::table::Table<supra_framework::string::String, crystara::crystara_blindbox_v1::Lootbox>,
    }

    struct PendingReward has drop, store {
        buyer: address,
        creator: address,
        collection_name: supra_framework::string::String,
        quantity: u64,
        nonce: u64,
    }

    struct PendingRewards has key {
        rewards: supra_framework::table::Table<u64, crystara::crystara_blindbox_v1::PendingReward>,
        next_nonce: u64,
    }

    struct PermissionTypesAvailable has key {
        permission_types_available: vector<supra_framework::string::String>,
    }

    struct PermitCap has key {
        permit: 0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::deposit::SupraVRFPermit<crystara::crystara_blindbox_v1::ClientExample>,
    }

    struct PriceModifierUpdateEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        price_modifies_when_lack_of_certain_rarity: bool,
        rarities_price_modifier_if_sold_out_keys: vector<supra_framework::string::String>,
        rarities_price_modifier_if_sold_out_values: vector<u64>,
        timestamp: u64,
    }

    struct PriceUpdatedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        price: u64,
        price_coinType: supra_framework::string::String,
        timestamp: u64,
    }

    struct RaritiesSetEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        rarity_names: vector<supra_framework::string::String>,
        weights: vector<u64>,
        show_items_on_roll: vector<bool>,
        timestamp: u64,
    }

    struct RarityDirectPriceSetEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        rarity: supra_framework::string::String,
        price: u64,
        timestamp: u64,
    }

    struct RequiresKeyUpdateEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        requires_key: bool,
        timestamp: u64,
    }

    struct ResourceInfo has key {
        signer_cap: supra_framework::account::SignerCapability,
        signer_address: address,
    }

    struct SetKeyCollectionNameEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        key_collection_name: supra_framework::string::String,
        timestamp: u64,
    }

    struct TokenAddedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        token_name: supra_framework::string::String,
        token_uri: supra_framework::string::String,
        rarity: supra_framework::string::String,
        max_supply: u64,
        timestamp: u64,
    }

    struct TokenIdentifier has drop, store {
        creator: address,
        collection: supra_framework::string::String,
        name: supra_framework::string::String,
    }

    struct TokenIdentifierV2 has drop, store {
        creator: address,
        collection: supra_framework::string::String,
        name: supra_framework::string::String,
        property_version: u64,
    }

    struct TokensClaimedEvent has drop, store {
        claimer: address,
        claim_resource_address: address,
        tokens_claimed: vector<crystara::crystara_blindbox_v1::TokenIdentifier>,
        total_tokens: u64,
        timestamp: u64,
    }

    struct TokensClaimedEventV2 has drop, store {
        claimer: address,
        claim_resource_address: address,
        tokens_claimed: vector<crystara::crystara_blindbox_v1::TokenIdentifierV2>,
        total_tokens: u64,
        timestamp: u64,
    }

    struct UserClaimResourceInfo has key {
        resource_signer_cap: supra_framework::account::SignerCapability,
        resource_signer_address: address,
        claimable_tokens: vector<crystara::crystara_blindbox_v1::TokenIdentifier>,
    }

    struct UserClaimResourceInfoV2 has key {
        resource_signer_cap: supra_framework::account::SignerCapability,
        resource_signer_address: address,
        claimable_tokens: vector<crystara::crystara_blindbox_v1::TokenIdentifierV2>,
    }

    struct VRFCallbackReceivedEvent has drop, store {
        nonce: u64,
        caller_address: address,
        random_numbers: vector<u256>,
        timestamp: u64,
    }

    struct WhitelistRemovedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        removed_addresses: vector<address>,
        timestamp: u64,
    }

    struct WhitelistUpdatedEvent has drop, store {
        creator: address,
        collection_name: supra_framework::string::String,
        addresses: vector<address>,
        amounts: vector<u64>,
        replace_existing: bool,
        timestamp: u64,
    }

    public entry fun add_addresses_to_whitelist(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: vector<address>,
        arg3: vector<u64>,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun add_contract_to_vrf_whitelist(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun add_token_to_lootbox(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64
    ) {
        abort 0
    }

    public entry fun add_tokens_to_lootbox(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<vector<u8>>,
        arg3: vector<vector<u8>>,
        arg4: vector<u64>
    ) {
        abort 0
    }

    public entry fun claim_all_from_escrow(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun create_lootbox<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: bool,
        arg9: vector<u8>,
        arg10: vector<u8>,
        arg11: vector<u8>
    ) {
        abort 0
    }

    public entry fun create_lootbox_with_rarities<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: bool,
        arg7: vector<u8>,
        arg8: vector<u8>,
        arg9: vector<u8>,
        arg10: vector<vector<u8>>,
        arg11: vector<u64>,
        arg12: vector<bool>
    ) {
        abort 0
    }

    public entry fun create_lootbox_with_rarities_and_extension<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: bool,
        arg9: vector<u8>,
        arg10: vector<u8>,
        arg11: vector<u8>,
        arg12: vector<vector<u8>>,
        arg13: vector<u64>,
        arg14: vector<bool>,
        arg15: vector<u8>,
        arg16: vector<u8>
    ) {
        abort 0
    }

    public entry fun create_lootbox_with_rarities_v2<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: u64,
        arg8: bool,
        arg9: vector<u8>,
        arg10: vector<u8>,
        arg11: vector<u8>,
        arg12: vector<vector<u8>>,
        arg13: vector<u64>,
        arg14: vector<bool>
    ) {
        abort 0
    }

    public entry fun deposit_supra_to_vrf<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun deposit_supra_to_vrf_v2(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public fun deposit_to_escrow(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun distribute_latent_nonce(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: u256,
        arg4: u64,
        arg5: address
    ) {
        abort 0
    }

    public entry fun external_mutate_token_metadata(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String,
        arg5: supra_framework::string::String,
        arg6: vector<supra_framework::string::String>,
        arg7: vector<supra_framework::string::String>,
        arg8: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun external_mutate_token_uri(
        arg0: &signer,
        arg1: address,
        arg2: supra_framework::string::String,
        arg3: supra_framework::string::String,
        arg4: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun get_all_rarity_direct_prices(
        arg0: address,
        arg1: supra_framework::string::String
    ): (vector<supra_framework::string::String>, vector<supra_framework::option::Option<u64>>) {
        abort 0
    }

    #[view]
    public fun get_escrow_claim_address(
        arg0: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_lootbox_extension_bool(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<bool> {
        abort 0
    }

    #[view]
    public fun get_lootbox_extension_string(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_lootbox_extension_u256(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<u256> {
        abort 0
    }

    #[view]
    public fun get_lootbox_extension_u64(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    #[view]
    public fun get_lootbox_info_v1<T0>(
        arg0: address,
        arg1: supra_framework::string::String
    ): (address, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, u64, u64, bool, bool, u64, u64, u64, u64, u64, bool, vector<supra_framework::string::String>, vector<u64>, vector<bool>, vector<supra_framework::string::String>, supra_framework::option::Option<supra_framework::string::String>, supra_framework::option::Option<supra_framework::string::String>, supra_framework::option::Option<bool>) {
        abort 0
    }

    #[view]
    public fun get_lootbox_info_v2<T0>(
        arg0: address,
        arg1: supra_framework::string::String
    ): (address, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, u64, u64, bool, bool, u64, u64, u64, u64, u64, bool, vector<supra_framework::string::String>, vector<u64>, vector<bool>, vector<supra_framework::string::String>, supra_framework::string::String, supra_framework::string::String, bool) {
        abort 0
    }

    #[view]
    public fun get_lootbox_info_v3<T0>(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): (address, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, u64, u64, bool, bool, u64, u64, u64, u64, u64, bool, vector<supra_framework::string::String>, vector<u64>, vector<bool>, vector<supra_framework::string::String>, supra_framework::string::String, supra_framework::string::String, bool, bool, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_lootbox_info_v4<T0>(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): (address, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, u64, u64, bool, bool, u64, u64, u64, u64, u64, bool, vector<supra_framework::string::String>, vector<u64>, vector<bool>, vector<supra_framework::string::String>, supra_framework::string::String, supra_framework::string::String, bool, bool, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_lootbox_info_v5<T0>(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): (address, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String, u64, u64, bool, bool, u64, u64, u64, u64, u64, bool, vector<supra_framework::string::String>, vector<u64>, vector<bool>, vector<supra_framework::string::String>, supra_framework::string::String, supra_framework::string::String, bool, bool, u64, u64, u64, u64, u64, u64, address, u64, u64, u64, bool, bool, bool, supra_framework::string::String, supra_framework::string::String, supra_framework::string::String) {
        abort 0
    }

    #[view]
    public fun get_lootbox_maxsupply(
        arg0: address,
        arg1: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_lootbox_price<T0>(
        arg0: address,
        arg1: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_lootbox_rarities(
        arg0: address,
        arg1: supra_framework::string::String
    ): (vector<supra_framework::string::String>, vector<u64>, vector<bool>) {
        abort 0
    }

    #[view]
    public fun get_lootbox_rolled(
        arg0: address,
        arg1: supra_framework::string::String
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_lootbox_status(
        arg0: address,
        arg1: supra_framework::string::String
    ): (u64, u64, bool, bool) {
        abort 0
    }

    #[view]
    public fun get_module_resource_address(
    ): address {
        abort 0
    }

    #[view]
    public fun get_rarity_direct_price(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<u64> {
        abort 0
    }

    #[view]
    public fun get_remaining_claimable_tokens(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_token_rarity(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): supra_framework::option::Option<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_tokens_in_lootbox_by_rarity(
        arg0: vector<u8>,
        arg1: address,
        arg2: vector<u8>
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun get_whitelist_amount(
        arg0: address,
        arg1: vector<u8>,
        arg2: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_whitelist_amount_v2(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: address
    ): u64 {
        abort 0
    }

    public entry fun initialize_claim_account(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_direct_purchase_enabled(
        arg0: address,
        arg1: supra_framework::string::String
    ): bool {
        abort 0
    }

    public fun is_distribution_upgraded(
        arg0: &crystara::crystara_blindbox_v1::Lootbox
    ): bool {
        abort 0
    }

    #[view]
    public fun is_rarity_distribution_upgraded(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): bool {
        abort 0
    }

    #[view]
    public fun is_token_available_for_direct_purchase(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): bool {
        abort 0
    }

    public entry fun modify_lootbox_metadata(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>
    ) {
        abort 0
    }

    public entry fun modify_token_metadata(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>,
        arg4: vector<u8>,
        arg5: vector<u8>,
        arg6: vector<supra_framework::string::String>,
        arg7: vector<supra_framework::string::String>,
        arg8: vector<vector<u8>>
    ) {
        abort 0
    }

    public entry fun module_owner_force_dvrf_distribution(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: u256,
        arg4: address
    ) {
        abort 0
    }

    public entry fun mutate_collection_description(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun purchase_direct<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: vector<u8>
    ) {
        abort 0
    }

    public entry fun purchase_lootbox<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun purchase_multiple_lootboxes<T0>(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun receive_dvrf(
        arg0: u64,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: address,
        arg4: u8,
        arg5: u64
    ) {
        abort 0
    }

    public entry fun remove_addresses_from_whitelist(
        arg0: &signer,
        arg1: supra_framework::string::String,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun set_auto_activation_time(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_auto_whitelist_time(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_blindbox_minting_toggle<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_extension_rarity_distributions_toggle(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_external_address_permission(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: address,
        arg3: vector<u8>,
        arg4: bool
    ) {
        abort 0
    }

    public entry fun set_lootbox_extension_bool(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: bool
    ) {
        abort 0
    }

    public entry fun set_lootbox_extension_string(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootbox_extension_u256(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: u256
    ) {
        abort 0
    }

    public entry fun set_lootbox_extension_u64(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_lootbox_price<T0>(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_lootbox_status(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_epicgames(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_steam(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_twitch(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_twitter(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_website(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_lootboxsocial_youtube(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_max_mints_in_whitelist_phase(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_max_mints_per_wallet(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_rarities(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<vector<u8>>,
        arg3: vector<u64>,
        arg4: vector<bool>
    ) {
        abort 0
    }

    public entry fun set_rarities_with_colors(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<vector<u8>>,
        arg3: vector<u64>,
        arg4: vector<bool>,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public entry fun set_rarity_direct_price(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_rarity_direct_prices_batch(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<vector<u8>>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_royalty_percentage(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun set_whitelist_amounts(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<address>,
        arg3: vector<u64>
    ) {
        abort 0
    }

    public entry fun set_whitelist_status(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: bool
    ) {
        abort 0
    }

    #[view]
    public fun simulate_dvrf_result(
        arg0: u256,
        arg1: address,
        arg2: vector<u8>
    ): (supra_framework::string::String, supra_framework::string::String, u256) {
        abort 0
    }

    #[view]
    public fun simulate_dvrf_resultV2(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: u256
    ): (supra_framework::string::String, supra_framework::string::String, u256) {
        abort 0
    }

    public entry fun upgrade_lootbox_rarity_distribution(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun view_current_time(
    ): u64 {
        abort 0
    }

    #[view]
    public fun view_get_lootbox_tokens_by_rarity(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: supra_framework::string::String
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun view_receivable_rarities(
        arg0: address,
        arg1: supra_framework::string::String
    ): vector<supra_framework::string::String> {
        abort 0
    }

    #[view]
    public fun view_verify_selected_rarity(
        arg0: address,
        arg1: supra_framework::string::String,
        arg2: u256
    ): supra_framework::string::String {
        abort 0
    }
}
