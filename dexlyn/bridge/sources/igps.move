/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::igps`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::igps {

    struct GasOverheadEvent has drop, store {
        dest_domain: u32,
        gas: u256,
    }

    struct GasPaymentEvent has drop, store {
        dest_domain: u32,
        message_id: vector<u8>,
        gas_amount: u256,
        required_amount: u64,
        block_height: u64,
        transaction_hash: vector<u8>,
    }

    struct IgpState has key {
        owner_address: address,
        pending_owner_address: address,
        beneficiary: address,
        gas_overhead: supra_framework::table::Table<u32, u256>,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct SetBeneficiaryEvent has drop, store {
        beneficiary: address,
    }

    public entry fun accept_ownership(
        arg0: &signer
    ) {
        abort 0
    }

    public fun gas_payment(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u32,
        arg3: u256
    ) {
        abort 0
    }

    #[view]
    public fun get_beneficiary_address(): address {
        abort 0
    }

    #[view]
    public fun get_exchange_rate_and_gas_price(
        arg0: u32
    ): (u128, u128) {
        abort 0
    }

    #[view]
    public fun get_owner_address(): address {
        abort 0
    }

    #[view]
    public fun get_pending_owner_address(): address {
        abort 0
    }

    public entry fun pay_for_gas(
        arg0: &signer,
        arg1: vector<u8>,
        arg2: u32,
        arg3: u256
    ) {
        abort 0
    }

    #[view]
    public fun quote_dest_gas_fee_payment(
        arg0: u32,
        arg1: u256
    ): u256 {
        abort 0
    }

    #[view]
    public fun quote_gas_payment(
        arg0: u32,
        arg1: u256
    ): u256 {
        abort 0
    }

    public entry fun set_beneficiary(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun set_destination_gas_overhead(
        arg0: &signer,
        arg1: u32,
        arg2: u256
    ) {
        abort 0
    }

    public entry fun transfer_ownership(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }
}
