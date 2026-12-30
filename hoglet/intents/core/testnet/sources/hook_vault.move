/// Interface derived from the project testnet source for `hoglet_intents_core::hook_vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::hook_vault {

    struct UserStore has store {
        store_address: address,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct HookVaultState has store {
        vault_address: address,
        signer_cap: supra_framework::account::SignerCapability,
        balances: supra_framework::table::Table<address, u64>,
        locked: supra_framework::table::Table<address, u64>,
        total_locked: u64,
        total_deposited: u64,
        flash_loan_active: bool,
        flash_enabled: bool,
        max_flash_loan: u64,
        use_user_stores: bool,
        user_stores: supra_framework::table::Table<address, UserStore>,
    }

    struct HookVaultManager has key {
        flash_loan_fee_bps: u64,
        vaults: supra_framework::table::Table<address, HookVaultState>,
    }

    struct FlashLoanReceiptFA {
        token: address,
        vault: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
    }

    struct HookVaultCreated has drop, store {
        token: address,
        vault_address: address,
    }

    struct HookVaultDeposited has drop, store {
        token: address,
        user: address,
        amount: u64,
        new_balance: u64,
    }

    struct HookVaultWithdrawn has drop, store {
        token: address,
        user: address,
        amount: u64,
        new_balance: u64,
    }

    struct HookFlashLoanExecuted has drop, store {
        token: address,
        vault: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
        actual_inflow: u64,
    }

    struct HookFlashLoanFeesCollected has drop, store {
        token: address,
        recipient: address,
        amount: u64,
    }

    struct HookRewardsClaimed has drop, store {
        token: address,
        user: address,
        store: address,
        amount: u64,
    }

    struct HookRewardsWithdrawn has drop, store {
        token: address,
        user: address,
        store: address,
        amount: u64,
    }

    public(friend) fun create_vault( source: &signer, token: address, flash_enabled: bool, max_flash_loan: u64, use_user_stores: bool, ): address {
        abort 0
    }

    public(friend) fun set_flash_config( token: address, flash_enabled: bool, max_flash_loan: u64, ) {
        abort 0
    }

    public(friend) fun set_flash_loan_fee_bps(fee_bps: u64) {
        abort 0
    }

    public(friend) fun deposit_fa( user_addr: address, fa: supra_framework::fungible_asset::FungibleAsset, ): u64 {
        abort 0
    }

    public(friend) fun withdraw_to( token: address, user_addr: address, amount: u64, ): (supra_framework::fungible_asset::FungibleAsset, u64) {
        abort 0
    }

    public(friend) fun debit_for_settlement( token: address, maker: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun deposit_and_lock_for_order( user_addr: address, fa: supra_framework::fungible_asset::FungibleAsset, ): u64 {
        abort 0
    }

    public(friend) fun debit_locked_for_fill( token: address, maker: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun unlock_and_withdraw_to( token: address, maker: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun unlock_to_free(token: address, maker: address, amount: u64) {
        abort 0
    }

    public fun flash_loan_fa(token: address, amount: u64): (supra_framework::fungible_asset::FungibleAsset, FlashLoanReceiptFA) {
        abort 0
    }

    public fun repay_flash_loan_fa(payment: supra_framework::fungible_asset::FungibleAsset, receipt: FlashLoanReceiptFA) {
        abort 0
    }

    public entry fun collect_flash_loan_fees(admin: &signer, token: address, amount: u64, recipient: address) {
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

    #[view]
    public fun balance_of(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun total_locked_of(token: address): u64 {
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
    public fun vault_store_balance_of(token: address): u64 {
        abort 0
    }

    #[view]
    public fun flash_config_of(token: address): (bool, u64) {
        abort 0
    }

    #[view]
    public fun flash_loan_fee_bps(): u64 {
        abort 0
    }

    #[view]
    public fun available_flash_loan_fees(token: address): u64 {
        abort 0
    }

    #[view]
    public fun expected_flash_loan_fee(principal: u64): u64 {
        abort 0
    }

    #[view]
    public fun is_flash_loan_active(token: address): bool {
        abort 0
    }

    #[view]
    public fun uses_user_stores(token: address): bool {
        abort 0
    }

    public entry fun claim_rewards(user: &signer, token: address) {
        abort 0
    }

    public entry fun withdraw_rewards(user: &signer, token: address) {
        abort 0
    }

    #[view]
    public fun allocatable_rewards(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun user_store_address(user: address, token: address): address {
        abort 0
    }

    #[view]
    public fun pending_rewards(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun claimable_rewards(user: address, token: address): u64 {
        abort 0
    }

    #[view]
    public fun rewards_info(user: address, token: address): (u64, u64, u64, u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun is_reward_withdrawable(user: address, token: address): bool {
        abort 0
    }

    #[view]
    public fun user_store_balance_of(user: address, token: address): u64 {
        abort 0
    }

}
