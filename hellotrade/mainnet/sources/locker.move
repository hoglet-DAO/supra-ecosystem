/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::locker`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::locker {

    struct Lock has copy, drop, store {
        owner: address,
        unlock_time: u64,
    }

    struct LockExtended has drop, store {
        position: address,
        unlock_time: u64,
    }

    struct LockTransferred has drop, store {
        position: address,
        from: address,
        to: address,
    }

    struct Locked has drop, store {
        position: address,
        owner: address,
        unlock_time: u64,
    }

    struct Locker has key {
        extend_ref: supra_framework::object::ExtendRef,
        locks: supra_framework::smart_table::SmartTable<address, hellotrade::locker::Lock>,
    }

    struct Unlocked has drop, store {
        position: address,
        owner: address,
    }

    public entry fun collect_fees(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

    public entry fun extend_lock(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64) {
        abort 0
    }

    public fun forever(): u64 {
        abort 0
    }

    #[view]
    public fun is_permanent(arg0: address): bool {
        abort 0
    }

    public entry fun lock(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64) {
        abort 0
    }

    #[view]
    public fun lock_info(arg0: address): (bool, address, u64) {
        abort 0
    }

    public fun lock_position(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: u64, arg3: address) {
        abort 0
    }

    public fun lock_position_forever(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: address) {
        abort 0
    }

    public fun locker_address(): address {
        abort 0
    }

    public entry fun transfer_lock(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>, arg2: address) {
        abort 0
    }

    public entry fun unlock(arg0: &signer, arg1: supra_framework::object::Object<hellotrade::pool::Position>) {
        abort 0
    }

}
