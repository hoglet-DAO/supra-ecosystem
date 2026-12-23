/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::fee_collector`.
/// Signatures only; all function bodies abort.
module atmos::fee_collector {

    struct CoinFeeRecord has store {
        coin_address: std::string::String,
        source_records: supra_framework::smart_table::SmartTable<u8, atmos::fee_collector::SourceFeeDetail>,
        amount: u256,
        last_updated: u64,
        collection_count: u256,
    }

    struct FeeCollectionEvent has drop, store {
        user: address,
        integrator: address,
        referrer: address,
        amount: u64,
        coin_type_str: std::string::String,
        collection_type: u8,
        referee_discount_amount: u64,
        timestamp: u64,
        source_id: u8,
    }

    struct FeeCollectorState has store, key {
        treasury: address,
        fee_ledger: supra_framework::smart_table::SmartTable<address, atmos::fee_collector::RecipientFeeRecords>,
    }

    struct FeeDistributionEvent has drop, store {
        recipient: address,
        recipient_type: u8,
        amount: u64,
        coin_type_str: std::string::String,
        timestamp: u64,
    }

    struct RebateEvent has drop, store {
        user: address,
        amount: u64,
        coin_type_str: std::string::String,
        rebate_type: u8,
        source_id: u8,
        timestamp: u64,
    }

    struct RebateState has store, key {
        total_rebate_ledger: atmos::fee_collector::RecipientFeeRecords,
        rebate_ledger: supra_framework::smart_table::SmartTable<address, atmos::fee_collector::RecipientFeeRecords>,
    }

    struct RecipientFeeRecords has store {
        coin_records: supra_framework::smart_table::SmartTable<std::string::String, atmos::fee_collector::CoinFeeRecord>,
        coin_type_count: u256,
        total_collection_count: u256,
    }

    struct SourceFeeDetail has copy, drop, store {
        amount: u256,
        collection_count: u256,
    }

    struct TreasuryUpdatedEvent has drop, store {
        old_treasury: address,
        new_treasury: address,
        updated_by: address,
        timestamp: u64,
    }

    public fun collect_fee<T0>(
        arg0: address,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address,
        arg3: u8
    ) {
        abort 0
    }

    public fun deposit_dust_treasury<T0>(
        arg0: supra_framework::fungible_asset::FungibleAsset
    ) {
        abort 0
    }

    #[view]
    public fun get_fee_record(
        arg0: address,
        arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>
    ): (u256, u64, u256) {
        abort 0
    }

    #[view]
    public fun get_fee_record_by_source(
        arg0: address,
        arg1: std::string::String,
        arg2: u8
    ): (u256, u256) {
        abort 0
    }

    #[view]
    public fun get_fee_record_by_type(
        arg0: address,
        arg1: std::string::String
    ): (u256, u64, u256) {
        abort 0
    }

    #[view]
    public fun get_recipient_summary(
        arg0: address
    ): (u256, u256) {
        abort 0
    }

    #[view]
    public fun get_treasury(): address {
        abort 0
    }

    #[view]
    public fun get_user_rebate_record(
        arg0: address,
        arg1: std::string::String
    ): (u256, u64, u256) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

}
