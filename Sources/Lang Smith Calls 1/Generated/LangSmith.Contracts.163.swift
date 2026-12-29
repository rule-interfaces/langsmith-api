public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current.SsoSettings {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current.SsoSettings {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Current.SsoSettings.Item { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Orgs.Current.SsoSettings.Item {
    public func update(
        defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        metadataUrl: String? = nil,
        metadataXml: String? = nil,
        ssoGroupsEnabled: Bool? = nil,
        ssoGroupsClaimField: String? = nil,
        ssoGroupsRequired: Bool? = nil,
        ssoGroupsRoleSyncEnabled: Bool? = nil,
        attributeMapping: LangSmith.SupabaseAttributeMapping? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SSOProvider {
        try await self.contract.v1.orgs.current.ssoSettings.update(
            id: self.id,
            LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Update(
                defaultWorkspaceRoleId: defaultWorkspaceRoleId,
                defaultWorkspaceIds: defaultWorkspaceIds,
                defaultOrganizationRoleId: defaultOrganizationRoleId,
                metadataUrl: metadataUrl,
                metadataXml: metadataXml,
                ssoGroupsEnabled: ssoGroupsEnabled,
                ssoGroupsClaimField: ssoGroupsClaimField,
                ssoGroupsRequired: ssoGroupsRequired,
                ssoGroupsRoleSyncEnabled: ssoGroupsRoleSyncEnabled,
                attributeMapping: attributeMapping
            )
        )
    }

    public func delete() async throws(LangSmith.Failure) -> LangSmith.SSOProvider { try await self.contract.v1.orgs.current.ssoSettings.delete(id: self.id) }
}
