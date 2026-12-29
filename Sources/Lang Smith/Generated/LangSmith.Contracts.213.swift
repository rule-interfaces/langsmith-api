public import Lang_Smith_Calls_1

extension LangSmith.Path.V2.Workspaces {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V2.Workspaces {
    public var current: LangSmith.Path.V2.Workspaces.Current { .init(contract: contract) }
}
