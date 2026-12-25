/// Interface extracted from Supra testnet ABI for `0xc555f2820d96eec426c4155352711fb9668c7cb8ec68ec053eeb337cb1decb2f::vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_intents::vault {

    struct FlashLoanReceiptFA {
        token: address,
        amount_requested: u64,
        principal_outflow: u64,
        fee: u64,
    }

    struct VaultState has key {
        vault_addr: address,
        extend_ref: supra_framework::object::ExtendRef,
        balances: supra_framework::table::Table<address, supra_framework::table::Table<address, u64>>,
        locked: supra_framework::table::Table<address, supra_framework::table::Table<address, u64>>,
        total_deposited: supra_framework::table::Table<address, u64>,
        active_loans: vector<address>,
    }

    public fun assert_no_withdraw_hook(arg0: address, arg1: address) {
        abort 0
    }

    #[view]
    public fun available_flash_loan_fees(arg0: address): u64 {
        abort 0
    }

    #[view]
    public fun available_of(arg0: address, arg1: address): u64 {
        abort 0
    }

    #[view]
    public fun balance_of(arg0: address, arg1: address): u64 {
        abort 0
    }

    public entry fun collect_flash_loan_fees(arg0: &signer, arg1: address, arg2: u64, arg3: address) {
        abort 0
    }

    public(friend) fun debit_for_settlement(arg0: address, arg1: address, arg2: u64): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun debit_locked_for_fill(arg0: address, arg1: address, arg2: u64): supra_framework::fungible_asset::FungibleAsset {
        abort 0
    }

    public(friend) fun deposit_and_lock_for_order(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset): u64 {
        abort 0
    }

    public entry fun deposit_fa(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public fun deposit_fa_for(arg0: address, arg1: supra_framework::fungible_asset::FungibleAsset) {
        abort 0
    }

    public entry fun deposit_supra_coin(arg0: &signer, arg1: u64) {
        abort 0
    }

    #[view]
    public fun expected_flash_loan_fee(arg0: u64): u64 {
        abort 0
    }

    public fun flash_loan_fa(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: u64): (supra_framework::fungible_asset::FungibleAsset, hoglet_intents::vault::FlashLoanReceiptFA) {
        abort 0
    }

    public fun flash_loan_receipt_amount(arg0: &hoglet_intents::vault::FlashLoanReceiptFA): u64 {
        abort 0
    }

    public fun flash_loan_receipt_fee(arg0: &hoglet_intents::vault::FlashLoanReceiptFA): u64 {
        abort 0
    }

    public fun flash_loan_receipt_principal_outflow(arg0: &hoglet_intents::vault::FlashLoanReceiptFA): u64 {
        abort 0
    }

    public fun flash_loan_receipt_token(arg0: &hoglet_intents::vault::FlashLoanReceiptFA): address {
        abort 0
    }

    #[view]
    public fun locked_of(arg0: address, arg1: address): u64 {
        abort 0
    }

    public fun repay_flash_loan_fa(arg0: supra_framework::fungible_asset::FungibleAsset, arg1: hoglet_intents::vault::FlashLoanReceiptFA) {
        abort 0
    }

    #[view]
    public fun total_user_collateral(arg0: address): u64 {
        abort 0
    }

    public(friend) fun unlock_and_withdraw_to(arg0: address, arg1: address, arg2: u64) {
        abort 0
    }

    #[view]
    public fun vault_address(): address {
        abort 0
    }

    public entry fun withdraw_fa(arg0: &signer, arg1: address, arg2: u64) {
        abort 0
    }

    public entry fun withdraw_supra_coin(arg0: &signer, arg1: u64) {
        abort 0
    }

}
