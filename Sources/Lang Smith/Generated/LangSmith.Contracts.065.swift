public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Fleet {
    public struct Tenant: Sendable {
        package let contract: LangSmithContracts.API
        package let tenantId: String
    }
}

extension LangSmith.Path.V1.Fleet {
    public func tenant(_ tenantId: String) -> LangSmith.Path.V1.Fleet.Tenant { .init(contract: contract, tenantId: tenantId) }
}
