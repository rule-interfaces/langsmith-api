public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Sessions {
    public struct Resolutions: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Sessions {
    public var resolutions: LangSmith.Path.V1.Sessions.Resolutions { .init(contract: contract) }
}

extension LangSmith.Path.V1.Sessions.Resolutions {
    public func get(
        kind: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Kind,
        id: String? = nil,
        environment: LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery.Environment? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.AddressesResolveResponse {
        try await self.contract.v1.sessions.resolutions.get(LangSmithContracts1.V1.Sessions.Resolutions.Request.GetQuery(kind: kind, id: id, environment: environment))
    }
}
