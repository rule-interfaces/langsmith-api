public import Lang_Smith_Calls_1

extension LangSmith.Path.Workspaces {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.Workspaces {
    public var current: LangSmith.Path.Workspaces.Current { .init(contract: contract) }
}
