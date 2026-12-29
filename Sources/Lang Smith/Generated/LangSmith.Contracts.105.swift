public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken.Runs {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Runs {
    public var query: LangSmith.Path.V1.ShareToken.Runs.Query { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Runs.Query {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction(id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> LangSmith.ListPublicRunsResponse {
        try await self.contract.v1.`public`.runs.query(shareToken: self.shareToken, LangSmithContracts2.V1.Public.Runs.Query.RequestValues.CallAsFunction(id: id))
    }
}
