public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Public {
    public struct Threads: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Public {
    public var threads: LangSmith.Path.V2.Public.Threads { .init(contract: contract) }
}
