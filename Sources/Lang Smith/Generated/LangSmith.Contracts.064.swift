public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Fleet {
    public struct Agent: Sendable {
        package let contract: LangSmithContracts.API
        package let agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Fleet {
    public func agent(_ agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Fleet.Agent { .init(contract: contract, agentId: agentId) }
}

extension LangSmith.Path.V1.Fleet.Agent {
    public func get(include: LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery.Include? = nil) async throws(LangSmith.Failure) -> LangSmith.LangchainComSmithFleetAgentsAgent {
        try await self.contract.v1.fleet.agents.get(agentId: self.agentId, LangSmithContracts4.V1.Fleet.Agents.Request.GetQuery(include: include))
    }
}
