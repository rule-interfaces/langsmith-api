public import Lang_Smith_Calls_1

extension LangSmith.Path {
    public struct Orgs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path {
    public var orgs: LangSmith.Path.Orgs { .init(contract: contract) }
}
