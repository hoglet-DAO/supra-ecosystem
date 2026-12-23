/// Interface extracted from Supra mainnet ABI for `0x0dc694898dff98a1b0447e0992d0413e123ea80da1021d464a4fbaf0265870d8::emergency`.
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
