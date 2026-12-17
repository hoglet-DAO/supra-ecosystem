/// Interface extracted from Supra mainnet ABI for `0xe30a26a598182ea2e7d8b984d261ecca63c595e1c0c8a9b5f8b51b7387ed4c48::burnlock`.
/// Signatures only; all function bodies abort.
module dex::burnlock {

    struct Burned has drop, store {
        who: address,
        token: address,
        amount: u64,
        fee: u64,
        time: u64,
    }

    struct Claimed has drop, store {
        id: u64,
        owner: address,
        token: address,
        amount: u64,
        left: u64,
        time: u64,
    }

    struct Config has key {
        operator: address,
        pending: address,
        treasury: address,
        burn_fee: u64,
        lock_fee: u64,
        paused: bool,
        next_id: u64,
        burned: supra_framework::table::Table<address, u128>,
        burned_by: supra_framework::table::Table<dex::burnlock::Key, u128>,
        locked: supra_framework::table::Table<address, u128>,
        locks: supra_framework::table::Table<u64, address>,
        open_of: supra_framework::table::Table<address, vector<u64>>,
        extra: supra_framework::table::Table<u64, vector<u8>>,
    }

    struct Extended has drop, store {
        id: u64,
        owner: address,
        unlock_at: u64,
        time: u64,
    }

    struct Key has copy, drop, store {
        who: address,
        token: address,
    }

    struct Lock has key {
        id: u64,
        owner: address,
        token: address,
        amount: u64,
        claimed: u64,
        start: u64,
        unlock_at: u64,
        steps: u64,
        extend_ref: supra_framework::object::ExtendRef,
        extra: vector<u8>,
    }

    struct LockView has copy, drop, store {
        id: u64,
        owner: address,
        token: address,
        amount: u64,
        claimed: u64,
        start: u64,
        unlock_at: u64,
        steps: u64,
        unlocked: u64,
        next_unlock: u64,
    }

    struct Locked has drop, store {
        id: u64,
        owner: address,
        token: address,
        amount: u64,
        unlock_at: u64,
        steps: u64,
        fee: u64,
        time: u64,
    }

    struct SettingsChanged has drop, store {
        operator: address,
        treasury: address,
        burn_fee: u64,
        lock_fee: u64,
        paused: bool,
        time: u64,
    }

    public entry fun accept_operator(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun burn(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    #[view]
    public fun burned_by(
        arg0: address,
        arg1: address
    ): u128 {
        abort 0
    }

    public entry fun claim(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun extend(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun lock(
        arg0: &signer,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun lock_info(
        arg0: u64
    ): dex::burnlock::LockView {
        abort 0
    }

    #[view]
    public fun locks_info(
        arg0: vector<u64>
    ): vector<dex::burnlock::LockView> {
        abort 0
    }

    #[view]
    public fun locks_of(
        arg0: address
    ): vector<u64> {
        abort 0
    }

    public entry fun propose_operator(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_fees(
        arg0: &signer,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

    public entry fun set_paused(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_treasury(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    #[view]
    public fun settings(): (address, address, address, u64, u64, bool, u64) {
        abort 0
    }

    #[view]
    public fun totals(
        arg0: vector<address>
    ): (vector<u128>, vector<u128>) {
        abort 0
    }
}
