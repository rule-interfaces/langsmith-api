public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct SsoSettings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var ssoSettings: LangSmith.Path.V1.Orgs.Current.SsoSettings { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.SsoSettings {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.SSOProvider] { try await self.contract.v1.orgs.current.ssoSettings.list() }

    public func create(
        defaultWorkspaceRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        defaultWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        defaultOrganizationRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        metadataXml: String? = nil,
        metadataUrl: String? = nil,
        attributeMapping: LangSmith.SupabaseAttributeMapping? = nil,
        ssoGroupsEnabled: Bool? = nil,
        ssoGroupsClaimField: String? = nil,
        ssoGroupsRequired: Bool? = nil,
        ssoGroupsRoleSyncEnabled: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.SSOProvider {
        try await self.contract.v1.orgs.current.ssoSettings.create(
            LangSmithContracts1.V1.Orgs.Current.SsoSettings.Request.Create(
                defaultWorkspaceRoleId: defaultWorkspaceRoleId,
                defaultWorkspaceIds: defaultWorkspaceIds,
                defaultOrganizationRoleId: defaultOrganizationRoleId,
                metadataXml: metadataXml,
                metadataUrl: metadataUrl,
                attributeMapping: attributeMapping,
                ssoGroupsEnabled: ssoGroupsEnabled,
                ssoGroupsClaimField: ssoGroupsClaimField,
                ssoGroupsRequired: ssoGroupsRequired,
                ssoGroupsRoleSyncEnabled: ssoGroupsRoleSyncEnabled
            )
        )
    }
}
