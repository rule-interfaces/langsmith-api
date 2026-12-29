public import Lang_Smith_Calls_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V2.Sandboxes.Browser.Extensions {
    public struct Load: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Extensions {
    public var load: LangSmith.Path.V2.Sandboxes.Browser.Extensions.Load { .init(contract: contract, name: name) }
}

extension LangSmith.Path.V2.Sandboxes.Browser.Extensions.Load {
    public func callAsFunction() async throws(LangSmith.Failure) -> LangSmith.SandboxesLoadBrowserExtensionsResponse { try await self.contract.v2.sandboxes.browsers.extensions.load(name: self.name) }
}
