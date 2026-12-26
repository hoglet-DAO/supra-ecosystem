/// Interface extracted from Supra mainnet ABI for `0x93cc6143f53b3bea6aa8a95691fc7af8a505e22a4c7929f2188c7d21ecb7bb64::studio`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hellotrade::studio {

    struct AdminTransfer has drop, store {
        from: address,
        to: address,
        accepted: bool,
    }

    struct LaunchFeatures has drop, store {
        token: address,
        buy_tax_bps: u64,
        sell_tax_bps: u64,
        guard_duration: u64,
        vesting_schedules: u64,
        vested_amount: u64,
        airdrops: u64,
        airdropped_amount: u64,
        staking_pool: address,
        staking_reward: u64,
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
        staking: address,
        farm: address,
        referral: address,
        launched_at: u64,
    }

    struct LaunchRewards has drop, store {
        token: address,
        farm: address,
        farm_reward: u64,
        referral: address,
        referral_budget: u64,
    }

    struct Launched has drop, store {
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

    struct Studio has key {
        admin: address,
        pending_admin: address,
        extend_ref: supra_framework::object::ExtendRef,
        quote: address,
        launch_fee: u64,
        fee_recipient: address,
        nonce: u64,
        launches: supra_framework::smart_table::SmartTable<address, hellotrade::studio::LaunchInfo>,
        all: supra_framework::smart_vector::SmartVector<address>,
        by_creator: supra_framework::smart_table::SmartTable<address, vector<address>>,
    }

    public entry fun accept_admin(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun is_studio_token(arg0: address): bool {
        abort 0
    }

    public entry fun launch(arg0: &signer, arg1: std::string::String, arg2: std::string::String, arg3: u8, arg4: u64, arg5: u64, arg6: u64, arg7: u64, arg8: u64, arg9: vector<u8>, arg10: std::string::String, arg11: std::string::String, arg12: vector<u64>, arg13: address, arg14: vector<u64>, arg15: vector<address>, arg16: vector<u64>, arg17: vector<u64>, arg18: vector<u64>, arg19: vector<std::string::String>, arg20: vector<address>, arg21: vector<u64>, arg22: vector<u64>) {
        abort 0
    }

    #[view]
    public fun launch_count(): u64 {
        abort 0
    }

    #[view]
    public fun launch_info(arg0: address): (address, address, address, u64, address, address, address, u64) {
        abort 0
    }

    #[view]
    public fun launched_tokens(arg0: u64, arg1: u64): vector<address> {
        abort 0
    }

    public entry fun set_admin(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_launch_fee(arg0: &signer, arg1: u64, arg2: address) {
        abort 0
    }

    #[view]
    public fun settings(): (u64, address) {
        abort 0
    }

    #[view]
    public fun studio_address(): address {
        abort 0
    }

    #[view]
    public fun tokens_of(arg0: address): vector<address> {
        abort 0
    }

}
