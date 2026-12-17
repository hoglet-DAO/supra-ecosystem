/// Interface extracted from Supra mainnet ABI for `0xd6a0e979c0a05fadc1e545e0a445beb4de2dd33405f985948e0ea4a2abd89885::launch_vault`.
/// Signatures only; all function bodies abort. Not original upstream source.
module hoglet_core::launch_vault {

    #[view]
    public fun get_launch_vault_pending(): (u64, u64) {
        abort 0
    }

    public entry fun harvest_launch_vault() {
        abort 0
    }

}
