public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes {
    public struct Browser: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public func browser(_ name: String) -> LangSmith.Path.V2.Sandboxes.Browser { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Browser {
    public func get() async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserResponse { try await self.contract.v2.sandboxes.browsers.get(name: self.name) }
}
