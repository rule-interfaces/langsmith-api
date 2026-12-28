public import LangSmith_Calls_1

extension LangSmith.Path.V2 {
    public struct Public: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var `public`: LangSmith.Path.V2.Public { .init(contract: contract) }
}
