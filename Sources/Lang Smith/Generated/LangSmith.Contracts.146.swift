public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct V2: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var v2: LangSmith.Path.V2 { .init(contract: contract) }
}
