public import Lang_Smith_Types

extension LangSmith.Path.V1.Sso {
    public struct EmailVerification: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso {
    public var emailVerification: LangSmith.Path.V1.Sso.EmailVerification { .init(contract: contract) }
}
