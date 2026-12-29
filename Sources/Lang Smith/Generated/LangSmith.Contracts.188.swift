public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes {
    public struct Usage: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var usage: LangSmith.Path.V2.Sandboxes.Usage { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Usage {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesUsageResponse { try await self.contract.v2.sandboxes.usage.get() }
}
