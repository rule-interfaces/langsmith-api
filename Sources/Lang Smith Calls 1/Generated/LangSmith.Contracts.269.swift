public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Mcp: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var mcp: LangSmith.Path.V1.Mcp { .init(contract: contract) }
}
