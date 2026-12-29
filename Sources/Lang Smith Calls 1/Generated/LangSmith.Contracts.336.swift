import Lang_Smith_Contracts_4
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Platform {
    public struct IssuesAgent: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform {
    public var issuesAgent: LangSmith.Path.V1.Platform.IssuesAgent { .init(contract: contract) }
}

extension LangSmith.Path.V1.Platform.IssuesAgent {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.AgentIssuesAgent] { try await self.contract.v1.platform.issuesAgent.list() }
}
