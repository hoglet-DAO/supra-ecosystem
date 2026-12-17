/// Interface extracted from Supra mainnet ABI for `0x9672d46410f540b47d7e1f732640c776fa91ea1b909f871b9b2b7527b0ea90ae::teen_patti`.
/// Signatures only; all function bodies abort.
module supra_addr::teen_patti {

    struct ClientExample has store {
        dummy_field: bool,
    }

    struct PermitCap has key {
        permit: supra_addr::deposit::SupraVRFPermit<supra_addr::teen_patti::ClientExample>,
    }

    struct RandomNumberList has key {
        random_numbers: supra_framework::table::Table<u64, vector<u256>>,
    }

    public entry fun distribute(
        arg0: u64,
        arg1: vector<u8>,
        arg2: vector<u8>,
        arg3: address,
        arg4: u8,
        arg5: u64
    ) {
        abort 0
    }

    #[view]
    public fun get_rng_number_from_nonce(
        arg0: u64
    ): vector<u256> {
        abort 0
    }

    public entry fun reinit_module(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun remove_module() {
        abort 0
    }

    public entry fun rng_request(
        arg0: &signer,
        arg1: u8,
        arg2: u64,
        arg3: u64
    ) {
        abort 0
    }

    public entry fun rng_request_v2(
        arg0: u8,
        arg1: u64,
        arg2: u64
    ) {
        abort 0
    }

}
