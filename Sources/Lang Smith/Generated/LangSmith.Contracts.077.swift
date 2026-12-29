public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Session.Insights {
    public struct Config: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Insights {
    public func config(_ configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Session.Insights.Config { .init(contract: contract, sessionId: sessionId, configId: configId) }
}

extension LangSmith.Path.V1.Session.Insights.Config {
    public func update(
        name: String? = nil,
        description: String? = nil,
        config: LangSmith.CreateRunClusteringJobRequest? = nil,
        scheduleCron: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CreateClusteringJobConfigResponse {
        try await self.contract.v1.sessions.insights.configs.update(
            sessionId: self.sessionId,
            configId: self.configId,
            LangSmithContracts1.V1.Sessions.Insights.Configs.Request.Update(name: name, description: description, config: config, scheduleCron: scheduleCron)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.DeleteClusteringJobConfigResponse {
        try await self.contract.v1.sessions.insights.configs.delete(sessionId: self.sessionId, configId: self.configId)
    }
}
