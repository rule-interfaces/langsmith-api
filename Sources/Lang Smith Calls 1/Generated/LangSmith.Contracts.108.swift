public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Sessions: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var sessions: LangSmith.Path.V1.Sessions { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sessions {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        referenceFree: Bool? = nil,
        referenceDataset: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        datasetVersion: String? = nil,
        sortBy: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortBy? = nil,
        sortByDesc: Bool? = nil,
        metadata: String? = nil,
        sortByFeedbackKey: String? = nil,
        sortByFeedbackSource: LangSmithContracts1.V1.Sessions.Request.ListQuery.SortByFeedbackSource? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        facets: Bool? = nil,
        filter: String? = nil,
        includeStats: Bool? = nil,
        useApproxStats: Bool? = nil,
        statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        statsSelect: [String]? = nil,
        statsFilter: String? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.TracerSession] {
        try await self.contract.v1.sessions.list(
            LangSmithContracts1.V1.Sessions.Request.ListQuery(
                referenceFree: referenceFree,
                referenceDataset: referenceDataset,
                id: id,
                name: name,
                nameContains: nameContains,
                datasetVersion: datasetVersion,
                sortBy: sortBy,
                sortByDesc: sortByDesc,
                metadata: metadata,
                sortByFeedbackKey: sortByFeedbackKey,
                sortByFeedbackSource: sortByFeedbackSource,
                offset: offset,
                limit: limit,
                tagValueId: tagValueId,
                facets: facets,
                filter: filter,
                includeStats: includeStats,
                useApproxStats: useApproxStats,
                statsStartTime: statsStartTime,
                statsSelect: statsSelect,
                statsFilter: statsFilter
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        _ query: LangSmithContracts1.V1.Sessions.Request.CreateQuery,
        _ request: LangSmithContracts1.V1.Sessions.Request.Create
    ) async throws(LangSmith.Failure) -> LangSmith.TracerSession {
        try await self.contract.v1.sessions.create(query, request)
    }

    public func delete(sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.sessions.delete(LangSmithContracts1.V1.Sessions.Request.DeleteQuery(sessionIds: sessionIds))
    }
}
