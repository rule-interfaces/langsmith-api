public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct Sandboxes: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var sandboxes: LangSmith.Path.V2.Sandboxes { .init(contract: contract) }
}
