public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Fleet {
    public struct Tenants: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Fleet {
    public var tenants: LangSmith.Path.V1.Fleet.Tenants { .init(contract: contract) }
}
