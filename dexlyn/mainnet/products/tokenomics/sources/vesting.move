/// Interface extracted from Supra mainnet ABI for `0xc7ce2262e340a8677529d509975f89305a71b03010c8865f8fc2d26c73b077f4::vesting`.
/// Signatures only; all function bodies abort.
module dexlyn_tokenomics::vesting {

    struct AdminWithdrawEvent has drop, store {
        admin: address,
        vesting_contract_address: address,
        amount: u64,
    }

    struct ChangeVestingWithdrawalEvent has copy, drop, store {
        old_withdrawal_address: address,
        new_withdrawal_address: address,
        contract_address: address,
    }

    struct CreateVestingContractEvent has drop, store {
        grant_amount: u64,
        withdrawal_address: address,
        vesting_contract: address,
    }

    struct SetAdminEvent has copy, drop, store {
        old_admin: address,
        new_admin: address,
    }

    struct SetBeneficiaryEvent has copy, drop, store {
        contract_address: address,
        shareholder: address,
        old_beneficiary: address,
        new_beneficiary: address,
    }

    struct ShareHolderRemovedEvent has drop, store {
        shareholder: address,
        beneficiary: supra_framework::option::Option<address>,
        amount: u64,
    }

    struct TerminateEvent has drop, store {
        admin: address,
        vesting_contract_address: address,
    }

    struct VestEvent has drop, store {
        admin: address,
        shareholder: address,
        vesting_contract: address,
        period_vested: u64,
    }

    struct VestingContract has key {
        state: u8,
        admin: address,
        beneficiaries: supra_framework::simple_map::SimpleMap<address, address>,
        shareholders: supra_framework::simple_map::SimpleMap<address, dexlyn_tokenomics::vesting::VestingRecord>,
        vesting_schedule: dexlyn_tokenomics::vesting::VestingSchedule,
        withdrawal_address: address,
        extendRef: supra_framework::object::ExtendRef,
    }

    struct VestingRecord has copy, drop, store {
        init_amount: u64,
        left_amount: u64,
        last_vested_period: u64,
    }

    struct VestingSchedule has copy, drop, store, key {
        schedules: vector<supra_framework::fixed_point32::FixedPoint32>,
        start_timestamp_secs: u64,
        period_duration: u64,
        last_vested_period: u64,
    }

    struct VestingStore has key {
        admin: address,
        extendRef: supra_framework::object::ExtendRef,
        vesting_contracts: vector<address>,
        nonce: u64,
    }

    public entry fun admin_withdraw(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun create_vesting_contract_with_amounts(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>,
        arg3: vector<u64>,
        arg4: u64,
        arg5: u64,
        arg6: u64,
        arg7: address
    ) {
        abort 0
    }

    #[view]
    public fun get_beneficiary_address(
        arg0: address,
        arg1: address
    ): address {
        abort 0
    }

    #[view]
    public fun get_remaining_grant(
        arg0: address,
        arg1: address
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_shareholder_vesting_record(
        arg0: address,
        arg1: address
    ): (u64, u64, u64) {
        abort 0
    }

    #[view]
    public fun get_vesting_schedule(
        arg0: address
    ): (address, address, u64, u64, u8) {
        abort 0
    }

    #[view]
    public fun get_vesting_store_address(): address {
        abort 0
    }

    public entry fun remove_shareholder(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun set_beneficiary(
        arg0: &signer,
        arg1: address,
        arg2: address,
        arg3: address
    ) {
        abort 0
    }

    public entry fun set_vesting_admin(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun terminate_vesting_contract(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun update_vesting_withdrwal_address(
        arg0: &signer,
        arg1: address,
        arg2: address
    ) {
        abort 0
    }

    public entry fun vest(
        arg0: address
    ) {
        abort 0
    }

    public entry fun vest_individual(
        arg0: address,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun view_shareholders(
        arg0: address
    ): vector<address> {
        abort 0
    }
}
