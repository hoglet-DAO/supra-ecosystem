/// Interface extracted from Supra mainnet ABI for `0xe085a5838d7b7bf7c49b0eb9f32bf9f372bd39ceb8ce4e19d20fc1a81b675e24::manager`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_buffer::manager {

    struct AdminNominatedEvent has drop, store {
        current_admin: address,
        pending_admin: address,
    }

    struct AdminTransferredEvent has drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct BufferAccounting has key {
        reserved_supra_principal: u64,
        claimable_supra_yield: u64,
        exchange_fee_bps: u64,
    }

    struct BufferConfig has key {
        signer_cap: supra_framework::account::SignerCapability,
        admin: address,
        pending_admin: address,
        is_paused: bool,
        whitelist: vector<address>,
    }

    struct EmergencyWithdrawCoinDetailEvent has drop, store {
        admin: address,
        paired_fa_metadata: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        amount: u64,
        destination: address,
    }

    struct EmergencyWithdrawCoinEvent has drop, store {
        admin: address,
        amount: u64,
        destination: address,
    }

    struct EmergencyWithdrawFAEvent has drop, store {
        admin: address,
        fa_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u64,
        destination: address,
    }

    struct ExchangeDetailEvent has drop, store {
        caller: address,
        deposited_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        iasset_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        base_amount_deposited: u64,
        iasset_amount_withdrawn: u64,
        fee_amount: u64,
    }

    struct ExchangeEvent has drop, store {
        caller: address,
        base_amount_deposited: u64,
        iasset_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
    }

    struct ExchangeFeeUpdatedEvent has drop, store {
        admin: address,
        old_fee_bps: u64,
        new_fee_bps: u64,
    }

    struct PauseStatusChangedEvent has drop, store {
        admin: address,
        is_paused: bool,
    }

    struct ReplenishDetailEvent has drop, store {
        admin: address,
        fa_metadata: supra_framework::option::Option<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>,
        base_amount: u64,
        source: u8,
    }

    struct ReplenishFinalizedEvent has drop, store {
        iasset_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount_received: u64,
    }

    struct ReplenishRequestEvent has drop, store {
        admin: address,
        base_amount: u64,
    }

    struct RewardsClaimedEvent has drop, store {
        admin: address,
        amount_claimed: u64,
    }

    struct WhitelistUpdatedEvent has drop, store {
        admin: address,
        protocol: address,
        is_whitelisted: bool,
    }

    struct YieldWithdrawnEvent has drop, store {
        admin: address,
        supra_amount: u64,
        destination: address,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun add_to_whitelist(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun claim_poel_rewards(arg0: &signer) {
        abort 0
    }

    public entry fun compound_supra_yield(arg0: &signer) {
        abort 0
    }

    public entry fun compound_yield<T0>(arg0: &signer) {
        abort 0
    }

    public entry fun emergency_withdraw_coin<T0>(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    public entry fun emergency_withdraw_fa(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64, arg3: address) {
        abort 0
    }

    public fun exchange_coin_for_launch<T0>(arg0: &signer, arg1: supra_framework::coin::Coin<T0>, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public fun exchange_fa_for_launch(arg0: &signer, arg1: supra_framework::fungible_asset::FungibleAsset, arg2: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    #[view]
    public fun get_admin(): (address) {
        abort 0
    }

    #[view]
    public fun get_all_supported_iassets(): (vector<supra_framework::object::Object<supra_framework::fungible_asset::Metadata>>) {
        abort 0
    }

    #[view]
    public fun get_available_collateral_fa_balance(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u64) {
        abort 0
    }

    #[view]
    public fun get_available_iasset_stock(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u64) {
        abort 0
    }

    #[view]
    public fun get_available_supra_balance(): (u64) {
        abort 0
    }

    #[view]
    public fun get_buffer_address(): (address) {
        abort 0
    }

    #[view]
    public fun get_claimable_supra_yield(): (u64) {
        abort 0
    }

    #[view]
    public fun get_exchange_fee_bps(): (u64) {
        abort 0
    }

    #[view]
    public fun get_pending_admin(): (address) {
        abort 0
    }

    #[view]
    public fun get_poel_available_capacity(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>): (u64) {
        abort 0
    }

    #[view]
    public fun get_reserved_supra_principal(): (u64) {
        abort 0
    }

    #[view]
    public fun get_whitelisted_protocols(): (vector<address>) {
        abort 0
    }

    #[view]
    public fun is_paused(): (bool) {
        abort 0
    }

    #[view]
    public fun is_whitelisted(arg0: address): (bool) {
        abort 0
    }

    public entry fun nominate_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun remove_from_whitelist(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun replenish_stock_finalize(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>) {
        abort 0
    }

    public entry fun replenish_stock_request<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun replenish_stock_request_fa(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64) {
        abort 0
    }

    public entry fun replenish_stock_request_with_deposit<T0>(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun replenish_stock_request_with_deposit_fa(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: u64) {
        abort 0
    }

    public entry fun set_exchange_fee_bps(arg0: &signer, arg1: u64) {
        abort 0
    }

    public entry fun set_pause(arg0: &signer, arg1: bool) {
        abort 0
    }

    public entry fun transfer_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun withdraw_yield(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

}
