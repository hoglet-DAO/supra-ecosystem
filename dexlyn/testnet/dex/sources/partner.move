/// Interface extracted from Supra testnet ABI for `0x4496a672452b0bf5eff5e1616ebfaf7695e14b02a12ed211dd4f28ac38a5d54c::partner`.
/// Signatures only; all function bodies abort.
module dexlyn_swap::partner {

    struct AcceptReceiverEvent has drop, store {
        name: std::string::String,
        receiver: address,
        timestamp: u64,
    }

    struct ClaimRefFeeEvent has drop, store {
        name: std::string::String,
        receiver: address,
        asset_type: address,
        amount: u64,
        timestamp: u64,
    }

    struct CreateEvent has drop, store {
        partner_address: address,
        fee_rate: u64,
        name: std::string::String,
        receiver: address,
        start_time: u64,
        end_time: u64,
        timestamp: u64,
    }

    struct Partner has store {
        metadata: dexlyn_swap::partner::PartnerMetadata,
        signer_capability: supra_framework::account::SignerCapability,
    }

    struct PartnerMetadata has copy, drop, store {
        partner_address: address,
        receiver: address,
        pending_receiver: address,
        fee_rate: u64,
        start_time: u64,
        end_time: u64,
    }

    struct Partners has key {
        data: supra_framework::table::Table<std::string::String, dexlyn_swap::partner::Partner>,
    }

    struct ReceiveRefFeeEvent has drop, store {
        name: std::string::String,
        amount: u64,
        asset_type: address,
        timestamp: u64,
    }

    struct TransferReceiverEvent has drop, store {
        name: std::string::String,
        old_receiver: address,
        new_receiver: address,
        timestamp: u64,
    }

    struct UpdateFeeRateEvent has drop, store {
        name: std::string::String,
        old_fee_rate: u64,
        new_fee_rate: u64,
        timestamp: u64,
    }

    struct UpdateTimeEvent has drop, store {
        name: std::string::String,
        start_time: u64,
        end_time: u64,
        timestamp: u64,
    }

    public fun accept_receiver(
        arg0: &signer,
        arg1: std::string::String
    ) {
        abort 0
    }

    public fun claim_ref_fee(
        arg0: &signer,
        arg1: std::string::String,
        arg2: address
    ) {
        abort 0
    }

    public fun create_partner(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: address,
        arg4: u64,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_ref_fee_rate(
        arg0: std::string::String
    ): u64 {
        abort 0
    }

    public fun initialize(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun partner_fee_rate_denominator(): u64 {
        abort 0
    }

    public fun receive_ref_fee(
        arg0: std::string::String,
        arg1: supra_framework::fungible_asset::FungibleAsset,
        arg2: address
    ) {
        abort 0
    }

    public fun transfer_receiver(
        arg0: &signer,
        arg1: std::string::String,
        arg2: address
    ) {
        abort 0
    }

    public fun update_fee_rate(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64
    ) {
        abort 0
    }

    public fun update_time(
        arg0: &signer,
        arg1: std::string::String,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

}
