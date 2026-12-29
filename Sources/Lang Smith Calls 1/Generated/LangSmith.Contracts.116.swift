public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Workspaces.Current.Secrets {
    public struct Encrypted: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Secrets {
    public var encrypted: LangSmith.Path.V1.Workspaces.Current.Secrets.Encrypted { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Secrets.Encrypted {
    public func get(
        service: LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery.Service,
        keyNames: [String]? = nil,
        expandIamRole: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.InternalSecretsResponse {
        try await self.contract.v1.workspaces.current.secrets.encrypted.get(
            LangSmithContracts1.V1.Workspaces.Current.Secrets.Encrypted.Request.GetQuery(service: service, keyNames: keyNames, expandIamRole: expandIamRole)
        )
    }
}
