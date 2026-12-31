public import Lang_Smith_Calls_1

extension LangSmith.Path.V1.Fleet.Tenant {
    public struct Users: Sendable {
        package let contract: LangSmithContracts.API
        package let tenantId: String
    }
}

extension LangSmith.Path.V1.Fleet.Tenant {
    public var users: LangSmith.Path.V1.Fleet.Tenant.Users { .init(contract: contract, tenantId: tenantId) }
}
