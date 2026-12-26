/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::vesting`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::vesting {

    struct BeneficiaryChanged has drop, store {
        id: u64,
        from: address,
        to: address,
    }

    struct Released has drop, store {
        id: u64,
        beneficiary: address,
        amount: u64,
    }

    struct Schedule has copy, drop, store {
        token: address,
        beneficiary: address,
        amount: u64,
        released: u64,
        start: u64,
        cliff: u64,
        duration: u64,
        label: std::string::String,
    }

    struct ScheduleCreated has drop, store {
        id: u64,
        token: address,
        beneficiary: address,
        amount: u64,
        start: u64,
        cliff: u64,
        duration: u64,
        label: std::string::String,
    }

    struct Vault has key {
        extend_ref: supra_framework::object::ExtendRef,
        schedules: supra_framework::smart_table::SmartTable<u64, hellotrade::vesting::Schedule>,
        count: u64,
        by_token: supra_framework::smart_table::SmartTable<address, vector<u64>>,
        by_beneficiary: supra_framework::smart_table::SmartTable<address, vector<u64>>,
    }

    public entry fun change_beneficiary(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    #[view]
    public fun count(): u64 {
        abort 0
    }

    public entry fun create(arg0: &signer, arg1: supra_framework::object::Object<supra_framework::fungible_asset::Metadata>, arg2: address, arg3: u64, arg4: u64, arg5: u64, arg6: std::string::String) {
        abort 0
    }

    public fun create_from(arg0: supra_framework::fungible_asset::FungibleAsset, arg1: address, arg2: u64, arg3: u64, arg4: std::string::String): u64 {
        abort 0
    }

    #[view]
    public fun releasable(arg0: u64): u64 {
        abort 0
    }

    public entry fun release(arg0: &signer, arg1: u64) {
        abort 0
    }

    #[view]
    public fun schedule(arg0: u64): (address, address, u64, u64, u64, u64, u64, std::string::String) {
        abort 0
    }

    #[view]
    public fun schedules_of_beneficiary(arg0: address): vector<u64> {
        abort 0
    }

    #[view]
    public fun schedules_of_token(arg0: address): vector<u64> {
        abort 0
    }

}
