public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Workspaces: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var workspaces: LangSmith.Path.Workspaces { .init(contract: contract) }
}
