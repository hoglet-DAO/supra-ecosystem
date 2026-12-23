/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::emergency`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::emergency {

    struct EmergencyAccountController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct IsDisabled has key {
        dummy_field: bool,
    }

    struct IsEmergency has key {
        dummy_field: bool,
    }

    public fun assert_no_emergency() {
        abort 0
    }

    public entry fun disable_forever(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_emergency_account_addr(): address {
        abort 0
    }

    public(friend) fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public fun is_disabled(): bool {
        abort 0
    }

    public fun is_emergency(): bool {
        abort 0
    }

    public entry fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun resume(
        arg0: &signer
    ) {
        abort 0
    }

}
