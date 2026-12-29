public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Fleet {
    public struct Org: Sendable {
        package let contract: LangSmithContracts.API
        package let orgId: String
    }
}

extension LangSmith.Path.V1.Fleet {
    public func org(_ orgId: String) -> LangSmith.Path.V1.Fleet.Org { .init(contract: contract, orgId: orgId) }
}
