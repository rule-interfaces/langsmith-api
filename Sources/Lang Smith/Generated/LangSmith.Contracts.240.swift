public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandbox {
    public struct Tunnel: Sendable {
        package let contract: LangSmithContracts.API
        package let sandboxId: String
    }
}

extension LangSmith.Path.V2.Sandbox {
    public var tunnel: LangSmith.Path.V2.Sandbox.Tunnel { .init(contract: contract, sandboxId: sandboxId) }
}

extension LangSmith.Path.V2.Sandbox.Tunnel {
    public func get(xSandboxPort: Int64? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v2.sandboxes.tunnel.get(sandboxId: self.sandboxId, LangSmithContracts.API.V2.Sandboxes.Tunnel.Request.GetHeaders(xSandboxPort: xSandboxPort))
    }
}
