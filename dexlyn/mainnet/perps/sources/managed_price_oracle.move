/// Interface extracted from Supra mainnet ABI for `0x215f242bec12c3d66b469668bc48b71e87fc1c7fd8e1764ac773423f0e2ba18b::managed_price_oracle`.
/// Signatures only; all function bodies abort.
module dexlyn::managed_price_oracle {

    public entry fun claim_allowed_update(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun deposit_apt(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun initialize_module(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun register_allowed_update<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun register_oracle<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun remove_allowed_update<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_is_spread_enabled<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun set_max_deviation_basis_points<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_max_price_update_delay<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_spread_basis_points_if_update_delay<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun set_supra_price_identifier<T0>(
        arg0: &signer,
        arg1: u32
    ) {
        abort 0
    }

    public entry fun set_switchboard_oracle_address<T0>(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_update_supra_enabled<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    public entry fun update<T0>(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }
}
