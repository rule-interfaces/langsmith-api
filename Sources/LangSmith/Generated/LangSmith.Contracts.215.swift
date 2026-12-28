public import LangSmith_Calls_1

extension LangSmith.Path.V2 {
    public struct Sql: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2 {
    public var sql: LangSmith.Path.V2.Sql { .init(contract: contract) }
}
