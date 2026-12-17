/// Interface extracted from Supra mainnet ABI for `0xfd566b048d7ea241ebd4d28a3d60a9eaaaa29a718dfff52f2ff4ca8581363b85::airdrop`.
/// Signatures only (not original source); all function bodies abort.
module crystara::airdrop {

    struct AirdropStore<phantom T0> has key {
        allocations: vector<crystara::airdrop::AllocationWithReason>,
        claims_enabled: bool,
        resource_signer_cap: supra_framework::account::SignerCapability,
    }

    struct Allocation has drop, store {
        addresses: vector<address>,
        amounts: vector<u64>,
    }

    struct AllocationSetEvent has drop, store {
        reason: supra_framework::string::String,
        total_amount: u64,
        recipient_count: u64,
    }

    struct AllocationWithReason has drop, store {
        reason: supra_framework::string::String,
        allocation: crystara::airdrop::Allocation,
    }

    struct ClaimEvent has drop, store {
        recipient: address,
        reason: supra_framework::string::String,
        amount: u64,
    }

    struct ClaimRecord<phantom T0> has key {
        claimed_reasons: vector<supra_framework::string::String>,
    }

    struct ClaimsEnabledEvent has drop, store {
        enabled: bool,
    }

    struct DepositEvent has drop, store {
        amount: u64,
    }

    public entry fun claim<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    public entry fun deposit_to_airdrop<T0>(
        arg0: &signer,
        arg1: u64
    ) {
        abort 0
    }

    public entry fun enable_claims<T0>(
        arg0: &signer,
        arg1: bool
    ) {
        abort 0
    }

    #[view]
    public fun get_airdrop_balance<T0>(
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_all_user_allocations<T0>(
        arg0: address
    ): (vector<supra_framework::string::String>, vector<u64>, vector<bool>) {
        abort 0
    }

    #[view]
    public fun get_total_allocation<T0>(
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_total_unclaimed_allocation<T0>(
    ): u64 {
        abort 0
    }

    #[view]
    public fun get_user_allocations<T0>(
        arg0: address
    ): (vector<supra_framework::string::String>, vector<u64>) {
        abort 0
    }

    public entry fun initialize<T0>(
        arg0: &signer
    ) {
        abort 0
    }

    #[view]
    public fun is_claims_enabled<T0>(
    ): bool {
        abort 0
    }

    public entry fun set_allocation<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>,
        arg3: supra_framework::string::String
    ) {
        abort 0
    }

    public entry fun set_allocation_v2<T0>(
        arg0: &signer,
        arg1: vector<address>,
        arg2: vector<u64>,
        arg3: vector<u8>
    ) {
        abort 0
    }
}
