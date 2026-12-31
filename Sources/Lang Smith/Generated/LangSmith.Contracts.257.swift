public import Lang_Smith_Calls_1

extension LangSmith.Path.Oauth {
    public struct Client: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var client: LangSmith.Path.Oauth.Client { .init(contract: contract) }
}
