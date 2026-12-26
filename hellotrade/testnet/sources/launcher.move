/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::launcher`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::launcher {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct LaunchFeeSet has drop, store {
        fee: u64,
        recipient: address,
    }

    struct LaunchInfo has copy, drop, store {
        creator: address,
        pool: address,
        position: address,
        unlock_time: u64,
        launched_at: u64,
    }

    struct Launcher has key {
        admin: address,
        pending_admin: address,
        extend_ref: supra_framework::object::ExtendRef,
        quote: address,
        launch_fee: u64,
        fee_recipient: address,
        nonce: u64,
        launches: supra_framework::smart_table::SmartTable<address, hellotrade::launcher::LaunchInfo>,
        all: supra_framework::smart_vector::SmartVector<address>,
        by_creator: supra_framework::smart_table::SmartTable<address, vector<address>>,
    }

    struct TokenLaunched has drop, store {
        creator: address,
        token: address,
        pool: address,
        position: address,
        name: std::string::String,
        symbol: std::string::String,
        decimals: u8,
        total_supply: u64,
        pool_supply: u64,
        paired_supra: u64,
        fee: u64,
        unlock_time: u64,
        scout: address,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    public entry fun launch(arg0: &signer, arg1: std::string::String, arg2: std::string::String, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: std::string::String, arg11: std::string::String) {
        abort 0
    }

    #[view]
    public fun launch_count(): u64 {
        abort 0
    }

    #[view]
    public fun launch_info(arg0: address): (address, address, address, u64, u64) {
        abort 0
    }

    #[view]
    public fun launched_tokens(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    #[view]
    public fun launcher_address(): address {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_launch_fee(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    #[view]
    public fun settings(): (u64, address, address) {
        abort 0
    }

    #[view]
    public fun tokens_of(arg0: address): vector<address> {
        abort 0
    }

}
