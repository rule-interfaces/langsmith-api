public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Oauth: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var oauth: LangSmith.Path.Oauth { .init(contract: contract) }
}
