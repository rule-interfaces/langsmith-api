public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken {
    public struct Run: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken {
    public var run: LangSmith.Path.V1.ShareToken.Run { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Run {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(excludeS3StoredAttributes: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.RunPublic {
        try await self.contract.v1.`public`.run.get(shareToken: self.shareToken, LangSmithContracts2.V1.Public.Run.Request.GetShareTokenQuery(excludeS3StoredAttributes: excludeS3StoredAttributes))
    }
}
