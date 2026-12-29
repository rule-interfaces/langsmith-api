public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1 {
    public struct ServiceAccount: Sendable {
        package let contract: LangSmithContracts.API
        package let serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func serviceAccount(_ serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ServiceAccount { .init(contract: contract, serviceAccountId: serviceAccountId) }
}

extension LangSmith.Path.V1.ServiceAccount {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail { try await self.contract.v1.serviceAccounts.get(serviceAccountId: self.serviceAccountId) }

    public func update(
        name: String? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail {
        try await self.contract.v1.serviceAccounts.update(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.Request.Update(name: name, roleId: roleId, orgRoleId: orgRoleId, workspaces: workspaces)
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail { try await self.contract.v1.serviceAccounts.delete(serviceAccountId: self.serviceAccountId) }

    public func apiKeys(description: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(LangSmith.Failure) -> LangSmith.APIKeyCreateResponse {
        try await self.contract.v1.serviceAccounts.apiKeys(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.Request.ApiKeys(description: description, expiresAt: expiresAt)
        ).body
    }

    public func apiKeysReply(
        description: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ServiceAccounts.Reply.ApiKeysHeaders, LangSmith.APIKeyCreateResponse> {
        try await self.contract.v1.serviceAccounts.apiKeys(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.Request.ApiKeys(description: description, expiresAt: expiresAt)
        )
    }
}
