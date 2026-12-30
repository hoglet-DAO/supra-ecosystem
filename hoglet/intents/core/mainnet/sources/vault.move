/// Interface derived from the project mainnet source for `hoglet_intents_core::vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents_core::vault {

    struct VaultState has key {
        vault_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        /// maker -> (token_metadata_addr -> 1: 1 credited balance),
        balances: supra_framework::table::Table<address, supra_framework::table::Table<address, u64>>,
        /// maker -> (token_metadata_addr -> amount locked by on-chain orders)
        locked: supra_framework::table::Table<address, supra_framework::table::Table<address, u64>>,
        /// token_metadata_addr -> sum of all credited 1: 1 user balances,
        total_deposited: supra_framework::table::Table<address, u64>,
        /// token_metadata_addr -> sum of all locked user balances
        total_locked: supra_framework::table::Table<address, u64>,
        /// tokens currently out on an active in-flight flash loan (re-entrancy lock)
        active_loans: vector<address>,
    }

    struct FlashLoanReceiptFA {
        token: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
    }

    public fun assert_no_withdraw_hook(owner: address, token: address) {
        abort 0
    }

    public(friend) fun deposit_fa( user: &signer, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun deposit_fa_for( recipient: address, fa: supra_framework::fungible_asset::FungibleAsset, ) {
        abort 0
    }

    public(friend) fun deposit_supra_coin( user: &signer, amount: u64, ) {
        abort 0
    }

    public entry fun withdraw_fa(user: &signer, token: address, amount: u64) {
        abort 0
    }

    public entry fun withdraw_supra_coin(user: &signer, amount: u64) {
        abort 0
    }

    public(friend) fun debit_for_settlement( maker: address, token: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun deposit_and_lock_for_order( user_addr: address, fa: supra_framework::fungible_asset::FungibleAsset, ): u64 {
        abort 0
    }

    public(friend) fun debit_locked_for_fill( maker: address, token: address, amount: u64, ): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun unlock_and_withdraw_to( maker: address, token: address, amount: u64, ) {
        abort 0
    }

    public(friend) fun unlock_to_free(maker: address, token: address, amount: u64) {
        abort 0
    }

    public fun flash_loan_fa(metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, amount: u64): (supra_framework::fungible_asset::FungibleAsset, FlashLoanReceiptFA) {
        abort 0
    }

    public fun repay_flash_loan_fa(payment: supra_framework::fungible_asset::FungibleAsset, receipt: FlashLoanReceiptFA) {
        abort 0
    }

    public fun flash_loan_receipt_token(receipt: &FlashLoanReceiptFA): address {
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

    #[view]
    public fun vault_address(): address {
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
    public fun total_user_collateral(token: address): u64 {
        abort 0
    }

    #[view]
    public fun available_flash_loan_fees(token: address): u64 {
        abort 0
    }

    #[view]
    public fun expected_flash_loan_fee(amount: u64): u64 {
        abort 0
    }

}
