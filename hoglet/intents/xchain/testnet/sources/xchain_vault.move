/// Interface derived from the project testnet source for `hoglet_intents_xchain::xchain_vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_xchain::xchain_vault {

    struct XChainTokenVaultState has store {
        vault_address: address,
        signer_cap: supra_framework::account::SignerCapability,
        balances: supra_framework::table::Table<address, u64>,
        locked: supra_framework::table::Table<address, u64>,
        total_deposited: u64,
        total_locked: u64,
        enabled: bool,
        max_locked: u64,
        profile: u8,
        flash_loan_active: bool,
        flash_enabled: bool,
        max_flash_loan: u64,
        flash_fees_accrued: u64,
    }

    struct XChainVaultManager has key {
        vaults: supra_framework::table::Table<address, XChainTokenVaultState>,
        factory_cap: supra_framework::account::SignerCapability,
        auto_list_vanilla: bool,
        default_auto_max_locked: u64,
        flash_loan_enabled: bool,
        flash_loan_fee_bps: u64,
    }

    struct FlashLoanReceiptFA {
        token: address,
        vault: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
    }

    struct XChainAutoListingUpdated has drop, store {
        enabled: bool,
        default_max_locked: u64,
    }

    struct XChainTokenRegistered has drop, store {
        token: address,
        vault_address: address,
        max_locked: u64,
        profile: u8,
    }

    struct XChainTokenEnabledUpdated has drop, store {
        token: address,
        enabled: bool,
    }

    struct XChainMaxLockedUpdated has drop, store {
        token: address,
        max_locked: u64,
    }

    struct XChainVaultCreated has drop, store {
        token: address,
        vault_address: address,
    }

    struct XChainDeposited has drop, store {
        user: address,
        token: address,
        amount_requested: u64,
        amount_debited: u64,
        amount_credited: u64,
        new_balance: u64,
    }

    struct XChainWithdrawn has drop, store {
        user: address,
        token: address,
        amount_requested: u64,
        amount_debited: u64,
        amount_received: u64,
        new_balance: u64,
    }

    struct XChainLocked has drop, store {
        owner: address,
        token: address,
        amount: u64,
    }

    struct XChainUnlocked has drop, store {
        owner: address,
        token: address,
        amount: u64,
    }

    struct XChainFlashLoanConfigUpdated has drop, store {
        enabled: bool,
        fee_bps: u64,
    }

    struct XChainTokenFlashConfigUpdated has drop, store {
        token: address,
        enabled: bool,
        max_flash_loan: u64,
    }

    struct XChainFlashLoanExecuted has drop, store {
        token: address,
        vault: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
        actual_inflow: u64,
    }

    struct XChainFlashLoanFeesCollected has drop, store {
        token: address,
        recipient: address,
        amount: u64,
    }

    struct XChainLockSpent has drop, store {
        owner: address,
        token: address,
        amount: u64,
        solver: address,
        treasury: address,
        fee_requested: u64,
        solver_received: u64,
        fee_received: u64,
    }

    public entry fun register_token(admin: &signer, token: address, max_locked: u64) {
        abort 0
    }

    public entry fun set_auto_listing(admin: &signer, enabled: bool, default_max_locked: u64) {
        abort 0
    }

    public entry fun set_token_enabled(admin: &signer, token: address, enabled: bool) {
        abort 0
    }

    public entry fun set_max_locked(admin: &signer, token: address, max_locked: u64) {
        abort 0
    }

    public entry fun set_flash_loan_config(admin: &signer, enabled: bool, fee_bps: u64) {
        abort 0
    }

    public entry fun set_token_flash_config(admin: &signer, token: address, enabled: bool, max_flash_loan: u64) {
        abort 0
    }

    public entry fun deposit(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public entry fun withdraw(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public(friend) fun lock( owner: address, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun unlock( owner: address, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun spend_locked( owner: address, token: address, amount: u64, solver: address, fee: u64, treasury: address, ): (u64, u64) {
        abort 0
    }

    public fun flash_loan_fa(token: address, amount: u64): (supra_framework::fungible_asset::FungibleAsset, FlashLoanReceiptFA) {
        abort 0
    }

    public fun repay_flash_loan_fa(payment: supra_framework::fungible_asset::FungibleAsset, receipt: FlashLoanReceiptFA) {
        abort 0
    }

    public fun flash_loan_receipt_token(receipt: &FlashLoanReceiptFA): address {
        abort 0
    }

    public fun flash_loan_receipt_vault(receipt: &FlashLoanReceiptFA): address {
        abort 0
    }

    public fun flash_loan_receipt_amount(receipt: &FlashLoanReceiptFA): u64 {
        abort 0
    }

    public fun flash_loan_receipt_principal_outflow(receipt: &FlashLoanReceiptFA): u64 {
        abort 0
    }

    public fun flash_loan_receipt_fee(receipt: &FlashLoanReceiptFA): u64 {
        abort 0
    }

    public entry fun collect_flash_loan_fees(admin: &signer, token: address, amount: u64, recipient: address) {
        abort 0
    }

    public fun assert_token_enabled(token: address): address {
        abort 0
    }

    #[view]
    public fun is_token_registered(token: address): bool {
        abort 0
    }

    #[view]
    public fun is_token_enabled(token: address): bool {
        abort 0
    }

    #[view]
    public fun vault_for_token(token: address): address {
        abort 0
    }

    #[view]
    public fun max_locked_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun profile_of(token: address): u8 {
        abort 0
    }

    #[view]
    public fun token_config_of(token: address): (address, bool, u64, u8) {
        abort 0
    }

    #[view]
    public fun balance_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun locked_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun available_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_deposited_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_locked_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun auto_listing_config(): (bool, u64) {
        abort 0
    }

    #[view]
    public fun get_flash_loan_config(): (bool, u64) {
        abort 0
    }

    #[view]
    public fun token_flash_config_of(token: address): (bool, u64) {
        abort 0
    }

    #[view]
    public fun is_flash_loan_active(token: address): bool {
        abort 0
    }

    #[view]
    public fun expected_flash_loan_fee(principal: u64): u64 {
        abort 0
    }

    #[view]
    public fun available_flash_loan_fees(token: address): u64 {
        abort 0
    }

    #[view]
    public fun vault_store_balance_of(token: address): u64 {
        abort 0
    }

}
