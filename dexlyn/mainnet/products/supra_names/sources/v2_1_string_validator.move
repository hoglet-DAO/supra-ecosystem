/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_string_validator`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_string_validator {

    public(friend) fun string_is_allowed(
        arg0: &supra_framework::string::String
    ): (bool, u64) {
        abort 0
    }

    public(friend) fun u128_to_string(
        arg0: u128
    ): supra_framework::string::String {
        abort 0
    }

    public(friend) fun utf8_to_vec_u64_fast(
        arg0: &vector<u8>
    ): vector<u64> {
        abort 0
    }
}
