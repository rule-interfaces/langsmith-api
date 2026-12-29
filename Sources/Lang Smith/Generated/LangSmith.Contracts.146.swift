public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct WellKnown: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var wellKnown: LangSmith.Path.WellKnown { .init(contract: contract) }
}
