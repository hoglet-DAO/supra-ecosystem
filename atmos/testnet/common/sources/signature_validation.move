/// Interface extracted from Supra testnet ABI for `0x1dea3f2de13090f2c46a22bedb9cc06f5c2487b583039851ffe8012b0fff246c::signature_validation`.
/// Signatures only; all function bodies abort.
module atmos::signature_validation {

    struct ClaimCampaignRewardsSignature has drop {
        campaign_id: u64,
        user_address: vector<u8>,
        pre_mint_atmos_won: u64,
        xp_won: u64,
        expire_time_in_seconds: u64,
    }

    #[view]
    public fun ceil_div_u128(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    #[view]
    public fun d3v_get_signatore_struct(
        arg0: u64,
        arg1: vector<u8>,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ): atmos::signature_validation::ClaimCampaignRewardsSignature {
        abort 0
    }

    #[view]
    public fun d3v_signatore_struct_view(
        arg0: u64,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64
    ): atmos::signature_validation::ClaimCampaignRewardsSignature {
        abort 0
    }

    #[view]
    public fun div_u128(
        arg0: u128,
        arg1: u128
    ): u128 {
        abort 0
    }

    #[view]
    public fun test_signature_verification(
        arg0: u64,
        arg1: address,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u8>
    ): bool {
        abort 0
    }

    public(friend) fun verify_campaign_claim_signature(
        arg0: u64,
        arg1: vector<u8>,
        arg2: u64,
        arg3: u64,
        arg4: u64,
        arg5: vector<u8>
    ) {
        abort 0
    }

    public(friend) fun verify_signature<T0>(
        arg0: &T0,
        arg1: vector<u8>
    ) {
        abort 0
    }

}
