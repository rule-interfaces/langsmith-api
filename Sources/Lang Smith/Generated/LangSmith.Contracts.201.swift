public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct Sessions: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var sessions: LangSmith.Path.V2.Sessions { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sessions {
    public func list(
        id: [String]? = nil,
        name: String? = nil,
        nameContains: String? = nil,
        referenceDatasetId: [String]? = nil,
        type: [LangSmithContracts.API.V2.Sessions.Request.ListQuery.TypeValue]? = nil,
        tagValueId: [String]? = nil,
        metadata: String? = nil,
        filter: String? = nil,
        sortBy: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortBy? = nil,
        sortOrder: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortOrder? = nil,
        sortByFeedbackKey: String? = nil,
        sortByFeedbackSource: LangSmithContracts.API.V2.Sessions.Request.ListQuery.SortByFeedbackSource? = nil,
        datasetVersion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        includeStats: Bool? = nil,
        includeFacets: Bool? = nil,
        useApproxStats: Bool? = nil,
        statsStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        statsSelect: [String]? = nil,
        statsFilter: String? = nil,
        cursor: String? = nil,
        pageSize: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.TracerSessionsListSessionsV2Response {
        try await self.contract.v2.sessions.list(
            LangSmithContracts.API.V2.Sessions.Request.ListQuery(
                id: id,
                name: name,
                nameContains: nameContains,
                referenceDatasetId: referenceDatasetId,
                type: type,
                tagValueId: tagValueId,
                metadata: metadata,
                filter: filter,
                sortBy: sortBy,
                sortOrder: sortOrder,
                sortByFeedbackKey: sortByFeedbackKey,
                sortByFeedbackSource: sortByFeedbackSource,
                datasetVersion: datasetVersion,
                includeStats: includeStats,
                includeFacets: includeFacets,
                useApproxStats: useApproxStats,
                statsStartTime: statsStartTime,
                statsSelect: statsSelect,
                statsFilter: statsFilter,
                cursor: cursor,
                pageSize: pageSize
            )
        )
    }

    public func create(
        type: LangSmithContracts.API.V2.Sessions.Request.Create.TypeValue,
        upsert: Bool? = nil,
        defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        description: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        evaluatorKeys: [String]? = nil,
        extra: JSON? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        kickedOffBy: String? = nil,
        longlivedTtlDays: Int64? = nil,
        name: String? = nil,
        numExamples: Int64? = nil,
        numRepetitions: Int64? = nil,
        referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tagValueIds: [String]? = nil,
        traceTier: LangSmithContracts.API.V2.Sessions.Request.Create.TraceTier? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.Session {
        try await self.contract.v2.sessions.create(
            LangSmithContracts.API.V2.Sessions.Request.CreateQuery(upsert: upsert),
            LangSmithContracts.API.V2.Sessions.Request.Create(
                type: type,
                defaultDatasetId: defaultDatasetId,
                description: description,
                endTime: endTime,
                evaluatorKeys: evaluatorKeys,
                extra: extra,
                id: id,
                kickedOffBy: kickedOffBy,
                longlivedTtlDays: longlivedTtlDays,
                name: name,
                numExamples: numExamples,
                numRepetitions: numRepetitions,
                referenceDatasetId: referenceDatasetId,
                startTime: startTime,
                tagValueIds: tagValueIds,
                traceTier: traceTier
            )
        ).body
    }

    public func delete(sessionIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> LangSmith.TracerSessionsDeleteSessionsResponse {
        try await self.contract.v2.sessions.delete(LangSmithContracts.API.V2.Sessions.Request.DeleteQuery(sessionIds: sessionIds))
    }

    public func createReply(
        type: LangSmithContracts.API.V2.Sessions.Request.Create.TypeValue,
        upsert: Bool? = nil,
        defaultDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        description: String? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        evaluatorKeys: [String]? = nil,
        extra: JSON? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        kickedOffBy: String? = nil,
        longlivedTtlDays: Int64? = nil,
        name: String? = nil,
        numExamples: Int64? = nil,
        numRepetitions: Int64? = nil,
        referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        tagValueIds: [String]? = nil,
        traceTier: LangSmithContracts.API.V2.Sessions.Request.Create.TraceTier? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts.API.V2.Sessions.Reply.CreateHeaders, LangSmith.Session> {
        try await self.contract.v2.sessions.create(
            LangSmithContracts.API.V2.Sessions.Request.CreateQuery(upsert: upsert),
            LangSmithContracts.API.V2.Sessions.Request.Create(
                type: type,
                defaultDatasetId: defaultDatasetId,
                description: description,
                endTime: endTime,
                evaluatorKeys: evaluatorKeys,
                extra: extra,
                id: id,
                kickedOffBy: kickedOffBy,
                longlivedTtlDays: longlivedTtlDays,
                name: name,
                numExamples: numExamples,
                numRepetitions: numRepetitions,
                referenceDatasetId: referenceDatasetId,
                startTime: startTime,
                tagValueIds: tagValueIds,
                traceTier: traceTier
            )
        )
    }
}
