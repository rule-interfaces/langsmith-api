public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Public.ShareToken {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public var runs: LangSmith.Path.V2.Public.ShareToken.Runs { .init(contract: contract, shareToken: shareToken) }
}
