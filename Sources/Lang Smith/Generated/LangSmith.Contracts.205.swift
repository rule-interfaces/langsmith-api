public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct Traces: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var traces: LangSmith.Path.V2.Traces { .init(contract: contract) }
}
