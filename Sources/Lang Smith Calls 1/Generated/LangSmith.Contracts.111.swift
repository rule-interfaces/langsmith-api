public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces {
    public var current: LangSmith.Path.V1.Workspaces.Current { .init(contract: contract) }
}
