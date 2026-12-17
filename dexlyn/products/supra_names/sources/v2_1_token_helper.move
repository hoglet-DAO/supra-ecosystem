/// Interface extracted from Supra mainnet ABI for `0x944f432f645bc38929c1995a71ac02366bd86af8c6f75ab378efc147d776c2f1::v2_1_token_helper`.
/// Signatures only; all function bodies abort.
module supra_names::v2_1_token_helper {

    public(friend) fun combine_sub_and_domain_str(
        arg0: supra_framework::option::Option<supra_framework::string::String>,
        arg1: supra_framework::string::String
    ): supra_framework::string::String {
        abort 0
    }

    public(friend) fun get_fully_qualified_domain_name(
        arg0: supra_framework::option::Option<supra_framework::string::String>,
        arg1: supra_framework::string::String
    ): supra_framework::string::String {
        abort 0
    }
}
