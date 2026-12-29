public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Sandbox {
    public struct Commands: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var commands: LangSmith.Path.V2.Sandbox.Commands { .init(contract: contract, sandboxId: sandboxId) }
}
