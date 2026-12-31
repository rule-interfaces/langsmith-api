public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Runs {
    public struct Users: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Runs {
    public var users: LangSmith.Path.V2.Runs.Users { .init(contract: contract) }
}
