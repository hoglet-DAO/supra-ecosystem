/// Interface extracted from Supra mainnet ABI for `0xe3948c9e3a24c51c4006ef2acc44606055117d021158f320062df099c4a94150::supra_oracle_verifier`.
/// Signatures only; all function bodies abort.
module supra_oracle::supra_oracle_verifier {

    struct DkgState has store, key {
        com_to_pub_key: supra_framework::simple_map::SimpleMap<u64, vector<u8>>,
    }

    struct DkgStateObjectController has key {
        transfer_ref: supra_framework::object::TransferRef,
        extend_ref: supra_framework::object::ExtendRef,
    }

    struct PublicKeyAdded has drop, store {
        committee_id: u64,
        public_key: vector<u8>,
        timestamp: u64,
    }

    struct PublicKeyRemoved has drop, store {
        committee_id: u64,
        public_key: vector<u8>,
        timestamp: u64,
    }

    public entry fun add_committee_public_key(
        arg0: &signer,
        arg1: u64,
        arg2: vector<u8>
    ) {
        abort 0
    }

    public fun committee_sign_verification(
        arg0: u64,
        arg1: vector<u8>,
        arg2: vector<u8>
    ): bool {
        abort 0
    }

    #[view]
    public fun get_committee_public_key(
        arg0: u64
    ): vector<u8> {
        abort 0
    }

    #[view]
    public fun get_committee_public_key_length(): u64 {
        abort 0
    }

    #[view]
    public fun get_dkg_object_address(): address {
        abort 0
    }

    entry fun migrate_to_multisig(
        arg0: &signer,
        arg1: address
    ) {
        abort 0
    }

    public entry fun remove_committee_public_key(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

}
