/// Interface extracted from Supra mainnet ABI for `0x3045d27b5fada1e30897a741fb184e48ef0bff3717aea23918ebc1e5c7153083::stake_fa_config`.
/// Signatures only; all function bodies abort. Not original upstream source.
module spike_staking::stake_fa_config {

    struct GlobalConfig has key {
        emergency_admin_address: address,
        treasury_admin_address: address,
        global_emergency_locked: bool,
    }

    public entry fun enable_global_emergency(arg0: &signer) {
        abort 0
    }

    #[view]
    public fun get_emergency_admin_address(): (address) {
        abort 0
    }

    #[view]
    public fun get_treasury_admin_address(): (address) {
        abort 0
    }

    #[view]
    public fun is_global_emergency(): (bool) {
        abort 0
    }

    public entry fun set_emergency_admin_address(arg0: &signer, arg1: address) {
        abort 0
    }

    public entry fun set_treasury_admin_address(arg0: &signer, arg1: address) {
        abort 0
    }

}
