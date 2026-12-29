public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_2
public import Lang_Smith_Types

extension LangSmith.Path.V1.ShareToken.Datasets {
    public struct Sessions: Sendable {
        package let contract: LangSmithContracts.API
        package let shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ShareToken.Datasets {
    public var sessions: LangSmith.Path.V1.ShareToken.Datasets.Sessions { .init(contract: contract, shareToken: shareToken) }
}

extension LangSmith.Path.V1.ShareToken.Datasets.Sessions {
    public func list(
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        datasetVersion: String? = nil,
        sortBy: LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery.SortBy? = nil,
        sortByDesc: Bool? = nil,
        sortByFeedbackKey: String? = nil,
        sortByFeedbackSource: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        facets: Bool? = nil,
        useApproxStats: Bool? = nil,
        statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        statsSelect: [String]? = nil,
        statsFilter: String? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.TracerSession] {
        try await self.contract.v1.`public`.datasets.sessions.list(
            shareToken: self.shareToken,
            LangSmithContracts2.V1.Public.Datasets.Sessions.Request.ListQuery(
                id: id,
                name: name,
                nameContains: nameContains,
                datasetVersion: datasetVersion,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                sortByFeedbackKey: sortByFeedbackKey,
                sortByFeedbackSource: sortByFeedbackSource,
                offset: offset,
                limit: limit,
                facets: facets,
                useApproxStats: useApproxStats,
                statsStartTime: statsStartTime,
                statsSelect: statsSelect,
                statsFilter: statsFilter
            )
        )
    }
}
