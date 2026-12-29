public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Session.Insights.Configs {
    public struct Generate: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Session.Insights.Configs {
    public var generate: LangSmith.Path.V1.Session.Insights.Configs.Generate { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Session.Insights.Configs.Generate {
    public func callAsFunction(
        userContext: [String: String],
        model: LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction.Model? = nil,
        clusterModel: String? = nil,
        summaryModel: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.GenerateClusteringJobConfigResponse {
        try await self.contract.v1.sessions.insights.configs.generate(
            sessionId: self.sessionId,
            LangSmithContracts1.V1.Sessions.Insights.Configs.Generate.RequestValues.CallAsFunction(userContext: userContext, model: model, clusterModel: clusterModel, summaryModel: summaryModel)
        )
    }
}
