public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct ServiceKey: Sendable {
        package let contract: LangSmithContracts.API
        package let apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public func serviceKey(_ apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Current.ServiceKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension LangSmith.Path.V1.Orgs.Current.ServiceKey {
    public func update(
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse {
        try await self.contract.v1.orgs.current.serviceKeys.update(apiKeyId: self.apiKeyId, LangSmithContracts1.V1.Orgs.Current.ServiceKeys.Request.Update(roleId: roleId, orgRoleId: orgRoleId))
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse { try await self.contract.v1.orgs.current.serviceKeys.delete(apiKeyId: self.apiKeyId) }
}
