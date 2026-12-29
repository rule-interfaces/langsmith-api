public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Agent: Sendable {
        package let contract: LangSmithContracts.API
        package let agentId: String
    }
}

extension LangSmith.Path.V1 {
    public func agent(_ agentId: String) -> LangSmith.Path.V1.Agent { .init(contract: contract, agentId: agentId) }
}

extension LangSmith.Path.V1.Agent {
    public func get(include: String? = nil) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgent {
        try await self.contract.v1.agents.get(agentId: self.agentId, LangSmithContracts3.V1.Agents.Request.GetQuery(include: include))
    }

    public func update(
        agentType: LangSmithContracts3.V1.Agents.Request.Update.AgentType? = nil,
        name: String? = nil,
        ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        sourceType: LangSmithContracts3.V1.Agents.Request.Update.SourceType? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AgentplatformAgent {
        try await self.contract.v1.agents.update(agentId: self.agentId, LangSmithContracts3.V1.Agents.Request.Update(agentType: agentType, name: name, ownerId: ownerId, sourceType: sourceType))
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.agents.delete(agentId: self.agentId) }
}
