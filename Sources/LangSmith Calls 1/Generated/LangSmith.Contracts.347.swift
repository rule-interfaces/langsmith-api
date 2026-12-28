public import LangSmith_Types

extension LangSmith.Path.V1.Platform.Orgs {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Platform.Orgs {
    public var current: LangSmith.Path.V1.Platform.Orgs.Current { .init(contract: contract) }
}
