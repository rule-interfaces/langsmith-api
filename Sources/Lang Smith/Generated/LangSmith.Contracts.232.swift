public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Sandbox.Execute {
    public struct Stream: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox.Execute {
    public var stream: LangSmith.Path.V2.Sandbox.Execute.Stream { .init(contract: contract, sandboxId: sandboxId) }
}
