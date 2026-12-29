public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform.SessionId {
    public struct AgentVersions: Sendable {
        package let contract: LangSmithContracts.API
        package let sessionId: String
    }
}

extension LangSmith.Path.V1.Platform.SessionId {
    public var agentVersions: LangSmith.Path.V1.Platform.SessionId.AgentVersions { .init(contract: contract, sessionId: sessionId) }
}

extension LangSmith.Path.V1.Platform.SessionId.AgentVersions {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.TracerSessionsAgentVersionResponse] { try await self.contract.v1.platform.sessions.agentVersions.list(sessionId: self.sessionId) }
}
