public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Session.Insights {
    public struct Configs: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Insights {
    public var configs: LangSmith.Path.V1.Session.Insights.Configs { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session.Insights.Configs {
    public func get(includePrebuilts: Bool? = nil) async throws(LangSmith.Failure) -> LangSmith.GetClusteringJobConfigsResponse {
        try await self.contract.v1.sessions.insights.configs.get(sessionId: self.sessionId, LangSmithContracts1.V1.Sessions.Insights.Configs.Request.GetQuery(includePrebuilts: includePrebuilts))
    }

    public func create(
        name: String,
        config: LangSmith.CreateRunClusteringJobRequest,
        description: String? = nil,
        scheduleCron: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CreateClusteringJobConfigResponse {
        try await self.contract.v1.sessions.insights.configs.create(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Create(name: name, config: config, description: description, scheduleCron: scheduleCron)
        )
    }
}
