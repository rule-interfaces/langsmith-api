public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.ShareToken.Runs {
    public struct Query: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V2.ShareToken.Runs {
    public var query: LangSmith.Path.V2.ShareToken.Runs.Query { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V2.ShareToken.Runs.Query {
    public func callAsFunction(
        selects: [LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction.Selects]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.QueryQueryTraceResponseBody {
        try await self.contract.v2.`public`.runs.query(shareToken: self.shareToken, LangSmithContracts.API.V2.Public.Runs.Query.RequestValues.CallAsFunction(selects: selects))
    }
}
