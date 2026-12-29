public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken.Run {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Run {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ShareToken.Run.Item { .init(contract: contract, shareToken: shareToken, id: id) }
}

extension LangSmith.Path.V1.ShareToken.Run.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(excludeS3StoredAttributes: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.RunPublic {
        try await self.contract.v1.`public`.run.get(
            shareToken: self.shareToken,
            id: self.id,
            LangSmithContracts2.V1.Public.Run.Request.GetShareTokenIdQuery(excludeS3StoredAttributes: excludeS3StoredAttributes)
        )
    }
}
