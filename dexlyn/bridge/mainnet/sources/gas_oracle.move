/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::gas_oracle`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::gas_oracle {

    struct GasData has store {
        token_exchange_rate: u128,
        gas_price: u128,
    }

    struct OracleState has key {
        owner_address: address,
        pending_owner_address: address,
        gas_data_set: supra_framework::simple_map::SimpleMap<u32, dexlyn_bridge_core::gas_oracle::GasData>,
    }

    struct OwnershipTransferStarted has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct OwnershipTransferred has drop, store {
        previous_owner: address,
        new_owner: address,
    }

    struct SetGasDataEvent has drop, store {
        remote_domain: u32,
        token_exchange_rate: u128,
        gas_price: u128,
    }

    public entry fun accept_ownership(
        arg0: &signer
    ) {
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

    public entry fun set_remote_gas_data(
        arg0: &signer,
        arg1: u32,
        arg2: u128,
        arg3: u128
    ) {
        abort 0
    }

    public entry fun set_remote_gas_data_list(
        arg0: &signer,
        arg1: vector<u32>,
        arg2: vector<u128>,
        arg3: vector<u128>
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
