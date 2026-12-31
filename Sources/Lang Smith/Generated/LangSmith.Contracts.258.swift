public import Lang_Smith_Calls_1

extension LangSmith.Path.Oauth {
    public struct Device: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Oauth {
    public var device: LangSmith.Path.Oauth.Device { .init(contract: contract) }
}
