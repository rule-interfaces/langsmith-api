public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Session {
    public struct Insights: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session {
    public var insights: LangSmith.Path.V1.Session.Insights { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session.Insights {
    public func get(
        limit: Int64? = nil,
        offset: Int64? = nil,
        configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        legacy: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GetRunClusteringJobsResponse {
        try await self.contract.v1.sessions.insights.get(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Insights.Request.GetSessionIdQuery(limit: limit, offset: offset, configId: configId, legacy: legacy)
        )
    }

    public func create(
        configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        lastNHours: Int64? = nil,
        hierarchy: [Int64]? = nil,
        partitions: [String: String]? = nil,
        sample: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Sample? = nil,
        summaryPrompt: String? = nil,
        filter: String? = nil,
        name: String? = nil,
        attributeSchemas: JSON? = nil,
        userContext: [String: String]? = nil,
        model: LangSmithContracts1.V1.Sessions.Insights.Request.Create.Model? = nil,
        clusterModel: String? = nil,
        summaryModel: String? = nil,
        isScheduled: Bool? = nil,
        validateModelSecrets: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CreateRunClusteringJobResponse {
        try await self.contract.v1.sessions.insights.create(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Insights.Request.Create(
                configId: configId,
                startTime: startTime,
                endTime: endTime,
                lastNHours: lastNHours,
                hierarchy: hierarchy,
                partitions: partitions,
                sample: sample,
                summaryPrompt: summaryPrompt,
                filter: filter,
                name: name,
                attributeSchemas: attributeSchemas,
                userContext: userContext,
                model: model,
                clusterModel: clusterModel,
                summaryModel: summaryModel,
                isScheduled: isScheduled,
                validateModelSecrets: validateModelSecrets
            )
        )
    }
}
