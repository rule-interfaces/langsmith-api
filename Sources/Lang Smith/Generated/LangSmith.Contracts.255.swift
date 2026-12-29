public import Lang_Smith_Calls_1

extension LangSmith.Path.Me {
    public struct Providers: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Me {
    public var providers: LangSmith.Path.Me.Providers { .init(contract: contract) }
}
