public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ShareToken.Datasets {
    public struct Comparative: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Datasets {
    public var comparative: LangSmith.Path.V1.ShareToken.Datasets.Comparative { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Comparative {
    public func list(
        name: String? = nil,
        nameContains: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortBy: LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery.SortBy? = nil,
        sortByDesc: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.PublicComparativeExperiment] {
        try await self.contract.v1.`public`.datasets.comparative.list(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Datasets.Comparative.Request.ListQuery(name: name, nameContains: nameContains, offset: offset, limit: limit, sortBy: sortBy, sortByDesc: sortByDesc)
        )
    }
}
