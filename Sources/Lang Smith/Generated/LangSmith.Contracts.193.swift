public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Sandboxes.Browser {
    public struct Extensions: Sendable {
        package let contract: LangSmithContracts.API
        package let name: String
    }
}

extension LangSmith.Path.V2.Sandboxes.Browser {
    public var extensions: LangSmith.Path.V2.Sandboxes.Browser.Extensions { .init(contract: contract, name: name) }
}
