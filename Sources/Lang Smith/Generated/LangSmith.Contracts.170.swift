public import Lang_Smith_Calls_1

extension LangSmith.Path.V2 {
    public struct Runs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var runs: LangSmith.Path.V2.Runs { .init(contract: contract) }
}
