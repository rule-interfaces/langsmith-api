public import Lang_Smith_Calls_1

extension LangSmith.Path.V1 {
    public struct AgentBuilder: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var agentBuilder: LangSmith.Path.V1.AgentBuilder { .init(contract: contract) }
}
