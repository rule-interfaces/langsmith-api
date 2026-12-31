public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Sandbox {
    public struct NetworkLogs: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var networkLogs: LangSmith.Path.V2.Sandbox.NetworkLogs { .init(contract: contract, sandboxId: sandboxId) }
}
