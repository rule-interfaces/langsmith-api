public import Lang_Smith_Calls_1
public import Lang_Smith_Types

extension LangSmith.Path.V2.Sandboxes {
    public struct Browsers: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Sandboxes {
    public var browsers: LangSmith.Path.V2.Sandboxes.Browsers { .init(contract: contract) }
}

extension LangSmith.Path.V2.Sandboxes.Browsers {
    public func create(
        deleteAfterStopSeconds: Int64? = nil,
        hidpi: Bool? = nil,
        idleTtlSeconds: Int64? = nil,
        memBytes: Int64? = nil,
        name: String? = nil,
        proxyConfig: LangSmith.SandboxesProxyConfig? = nil,
        vcpus: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SandboxesBrowserResponse {
        try await self.contract.v2.sandboxes.browsers.create(
            LangSmithContracts.API.V2.Sandboxes.Browsers.Request.Create(
                deleteAfterStopSeconds: deleteAfterStopSeconds,
                hidpi: hidpi,
                idleTtlSeconds: idleTtlSeconds,
                memBytes: memBytes,
                name: name,
                proxyConfig: proxyConfig,
                vcpus: vcpus
            )
        )
    }
}
