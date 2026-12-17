/// Interface extracted from Supra mainnet ABI for `0xcc92c44b2cb8b79acc6d5e7e47761b130095f20432340cc529d8ed6d10613fc0::flash_loan`.
/// Signatures only; all function bodies abort. Not original upstream source.
module no_loss_lottery::flash_loan {

    struct FlashLoanBorrowed has copy, drop, store {
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        amount: u64,
        fee: u64,
    }

    struct FlashLoanConfig has key {
        fee_recipient: address,
        fee_bps: u64,
        min_fee: u64,
        max_loan_bps: u64,
        active_loan: bool,
        total_loans_count: u64,
        total_fees_by_asset: supra_framework::table::Table<address, u128>,
    }

    struct FlashLoanConfigUpdated has copy, drop, store {
        fee_recipient: address,
        fee_bps: u64,
        min_fee: u64,
        max_loan_bps: u64,
    }

    struct FlashLoanReceipt {
        iasset_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        borrowed_amount: u64,
        fee_amount: u64,
        vault_balance_before: u64,
    }

    struct FlashLoanRepaid has copy, drop, store {
        asset: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        returned: u64,
        fee_paid: u64,
        fee_recipient: address,
    }

    public fun borrow(arg0: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg1: u64): (supra_framework::fungible_asset::FungibleAsset, no_loss_lottery::flash_loan::FlashLoanReceipt) {
        abort 0
    }

    #[view]
    public fun get_flash_loan_config(): (bool, address, u64, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun get_total_fees_collected(arg0: address): (u128) {
        abort 0
    }

    #[view]
    public fun quote_fee(arg0: u64): (u64) {
        abort 0
    }

    public fun repay(arg0: supra_framework::fungible_asset::FungibleAsset, arg1: no_loss_lottery::flash_loan::FlashLoanReceipt) {
        abort 0
    }

    public entry fun set_flash_loan_config(arg0: &signer, arg1: address, arg2: u64, arg3: u64, arg4: u64) {
        abort 0
    }

}
