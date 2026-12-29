public import Lang_Smith_Types

extension LangSmith.Path.V1.Sso {
    public struct Settings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sso {
    public var settings: LangSmith.Path.V1.Sso.Settings { .init(contract: contract) }
}
