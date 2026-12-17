/// Interface extracted from Supra mainnet ABI for `0xda20f7d0ec813c751926f06004a10bc6ee1eefc96798f6a1aa31447ee146f932::vesting_with_drip`.
/// Signatures only; all function bodies abort.
module dfmm_framework::vesting_with_drip {

    struct AdminResidueWithdraw has copy, drop, store {
        admin: address,
        vc_address: address,
        amount_withdrawn: u64,
    }

    struct DripEvent has copy, drop, store {
        shareholder: address,
        beneficiary: address,
        total_amount_dripped: u64,
        total_amount_vested: u64,
    }

    struct DripVestingContract has key {
        admin: address,
        shareholders: supra_framework::smart_table::SmartTable<address, dfmm_framework::vesting_with_drip::VestingRecord>,
        vesting_schedule: dfmm_framework::vesting_with_drip::Schedule,
        drip_schedule: dfmm_framework::vesting_with_drip::Schedule,
        vc_signer_cap: supra_framework::account::SignerCapability,
        fa_metadata: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        residue_amount: u64,
        status: u8,
    }

    struct DripVestingContractClosed has copy, drop, store {
        vc_address: address,
        amount_withdrawn: u64,
    }

    struct DripVestingContractCreated has copy, drop, store {
        admin: address,
        contract_address: address,
    }

    struct DripVestingContractPaused has copy, drop, store {
        vc_address: address,
    }

    struct DripVestingContractResumed has copy, drop, store {
        vc_address: address,
    }

    struct DripVestingContractTerminated has copy, drop, store {
        vc_address: address,
        amount_withdrawn: u64,
    }

    struct OldNewShareholders has copy, drop, store {
        old_shareholder: address,
        new_shareholder: address,
    }

    struct PercentWithMultiplicity has copy, drop, store {
        percentage: u64,
        multiplicity: u64,
    }

    struct Schedule has copy, drop, store {
        percentages: vector<dfmm_framework::vesting_with_drip::PercentWithMultiplicity>,
        period_duration_secs: u64,
    }

    struct ShareholderBeneficiariesUpdatedByAdmin has copy, drop, store {
        vc_address: address,
        beneficiaries_updated: vector<dfmm_framework::vesting_with_drip::ShareholderNewBeneficiary>,
    }

    struct ShareholderBeneficiaryUpdated has copy, drop, store {
        vc_address: address,
        shareholder: address,
        new_beneficiary: address,
    }

    struct ShareholderNewBeneficiary has copy, drop, store {
        shareholder: address,
        new_beneficiary: address,
    }

    struct ShareholderResidueAndVested has copy, drop, store {
        shareholder: address,
        residue_amount: u64,
        total_vested: u64,
    }

    struct ShareholdersRemoved has copy, drop, store {
        vc_address: address,
        shareholders: vector<address>,
    }

    struct ShareholdersReplaced has copy, drop, store {
        vc_address: address,
        shareholders_replaced: vector<dfmm_framework::vesting_with_drip::OldNewShareholders>,
    }

    struct ShareholdersVestingStopped has copy, drop, store {
        vc_address: address,
        shareholders_stopped: vector<dfmm_framework::vesting_with_drip::ShareholderResidueAndVested>,
    }

    struct VestingRecord has copy, drop, store {
        total_allocated: u64,
        total_dripped: u64,
        vesting_start_time: u64,
        vesting_end_time: u64,
        has_vesting_stopped: bool,
        drip_start_time: u64,
        scheduled_last_drip_time: u64,
        beneficiary: supra_framework::option::Option<address>,
    }

    public entry fun admin_close_vc(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun admin_pause_contract(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun admin_remove_shareholders(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun admin_replace_shareholders(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun admin_resume_contract(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun admin_set_beneficiaries(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>,
        arg3: vector<address>
    ) {
        abort 0
    }

    public entry fun admin_stop_vesting_for_shareholders(
        arg0: &signer,
        arg1: address,
        arg2: vector<address>
    ) {
        abort 0
    }

    public entry fun admin_terminate_contract(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun admin_withdraw_residue_amount(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun claim_drip(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_drip_vesting_contract_with_coin<T0>(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: vector<u64>,
        arg5: vector<u64>,
        arg6: u64,
        arg7: vector<address>,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: vector<u64>,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: vector<u8>
    ) {
        abort 0
    }

    public entry fun create_drip_vesting_contract_with_fa(
        arg0: &signer,
        arg1: vector<u64>,
        arg2: vector<u64>,
        arg3: u64,
        arg4: vector<u64>,
        arg5: vector<u64>,
        arg6: u64,
        arg7: vector<address>,
        arg8: vector<u64>,
        arg9: vector<u64>,
        arg10: vector<u64>,
        arg11: vector<u64>,
        arg12: vector<u64>,
        arg13: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>,
        arg14: vector<u8>
    ) {
        abort 0
    }

    #[view]
    public fun does_vesting_contract_exist(
        arg0: address
    ): bool {
        abort 0
    }

    #[view]
    public fun get_contract_balance(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_contract_drip_schedule(
        arg0: address
    ): dfmm_framework::vesting_with_drip::Schedule {
        abort 0
    }

    #[view]
    public fun get_contract_residue_amount(
        arg0: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_contract_status(
        arg0: address
    ): u8 {
        abort 0
    }

    #[view]
    public fun get_contract_vesting_schedule(
        arg0: address
    ): dfmm_framework::vesting_with_drip::Schedule {
        abort 0
    }

    #[view]
    public fun get_shareholders(
        arg0: address
    ): vector<address> {
        abort 0
    }

    #[view]
    public fun get_vesting_record(
        arg0: address,
        arg1: address
    ): dfmm_framework::vesting_with_drip::VestingRecord {
        abort 0
    }

    #[view]
    public fun is_admin(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    #[view]
    public fun is_shareholder(
        arg0: address,
        arg1: address
    ): bool {
        abort 0
    }

    public entry fun set_beneficiary(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

}
