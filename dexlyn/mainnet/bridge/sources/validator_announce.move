/// Interface extracted from Supra mainnet ABI for `0x3bedc37a136971b4f2517ce51abea93a68bff9220d076d54f1f20a5d57c8344c::validator_announce`.
/// Signatures only; all function bodies abort.
module dexlyn_bridge_core::validator_announce {

    struct AnnouncementEvent has drop, store {
        validator: address,
        storage_location: supra_framework::string::String,
    }

    struct ValidatorState has store, key {
        mailbox: address,
        domain: u32,
        storage_locations: supra_framework::simple_map::SimpleMap<address, vector<supra_framework::string::String>>,
        replay_protection: vector<vector<u8>>,
        validators_list: vector<address>,
    }

    public entry fun announce(
        arg0: &signer,
        arg1: address,
        arg2: vector<u8>,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    #[view]
    public fun get_announced_storage_locations(
        arg0: vector<address>
    ): vector<vector<supra_framework::string::String>> {
        abort 0
    }

    #[view]
    public fun get_announced_validators(): vector<address> {
        abort 0
    }

    public entry fun initialize(
        arg0: &signer,
        arg1: address,
        arg2: u32
    ) {
        abort 0
    }
}
