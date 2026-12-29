public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken {
    public struct Datasets: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken {
    public var datasets: LangSmith.Path.V1.ShareToken.Datasets { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Datasets {
    public func get(
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortBy: LangSmithContracts2.V1.Public.Datasets.Request.GetQuery.SortBy? = nil,
        sortByDesc: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.DatasetPublic {
        try await self.contract.v1.`public`.datasets.get(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Datasets.Request.GetQuery(offset: offset, limit: limit, sortBy: sortBy, sortByDesc: sortByDesc)
        )
    }
}
