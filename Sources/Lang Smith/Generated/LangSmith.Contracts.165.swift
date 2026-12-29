public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Public {
    public struct ShareToken: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.Public {
    public func shareToken(_ shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V2.Public.ShareToken { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.Public.ShareToken {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ThreadshareThreadManifest { try await self.contract.v2.`public`.threads.get(shareToken: self.shareToken) }
}
