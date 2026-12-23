/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::config`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::config {

    struct AcceptAuthEvent has drop, store {
        old_auth: address,
        new_auth: address,
        timestamp: u64,
    }

    struct ClmmACL has key {
        acl: dexlyn_swap::acl::ACL,
    }

    struct GlobalConfig has key {
        protocol_authority: address,
        protocol_pending_authority: address,
        protocol_fee_claim_authority: address,
        pool_create_authority: address,
        protocol_fee_rate: u64,
        is_pause: bool,
    }

    struct TransferAuthEvent has drop, store {
        old_auth: address,
        new_auth: address,
        timestamp: u64,
    }

    struct UpdateClaimAuthEvent has drop, store {
        old_auth: address,
        new_auth: address,
        timestamp: u64,
    }

    struct UpdateFeeRateEvent has drop, store {
        old_fee_rate: u64,
        new_fee_rate: u64,
        timestamp: u64,
    }

    struct UpdatePoolCreateEvent has drop, store {
        old_auth: address,
        new_auth: address,
        timestamp: u64,
    }

    public fun accept_protocol_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public fun add_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public fun allow_set_position_nft_uri(
        arg0: &signer
    ): bool {
        abort 0
    }

    public fun assert_initialize_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_pool_create_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_protocol_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_protocol_fee_claim_authority(
        arg0: &signer
    ) {
        abort 0
    }

    public fun assert_protocol_status() {
        abort 0
    }

    public fun assert_reset_init_price_authority(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun get_protocol_fee_rate(): u64 {
        abort 0
    }

    public fun init_clmm_acl(
        arg0: &signer
    ) {
        abort 0
    }

    public fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    public fun pause(
        arg0: &signer
    ) {
        abort 0
    }

    public fun remove_role(
        arg0: &signer,
        arg1: address,
        arg2: u8
    ) {
        abort 0
    }

    public fun transfer_protocol_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun unpause(
        arg0: &signer
    ) {
        abort 0
    }

    public fun update_pool_create_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun update_protocol_fee_claim_authority(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public fun update_protocol_fee_rate(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
