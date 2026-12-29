public import Coder
public import Email
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Orgs.Current {
    public struct Info: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var info: LangSmith.Path.V1.Orgs.Current.Info { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Info {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationInfo { try await self.contract.v1.orgs.current.info.get() }

    public func update(
        displayName: String? = nil,
        publicSharingDisabled: Bool? = nil,
        patCreationDisabled: Bool? = nil,
        apiKeyCreationFromApiKeysEnabled: Bool? = nil,
        unshareAll: Bool? = nil,
        jitProvisioningEnabled: Bool? = nil,
        workspaceAdminCanInviteToOrg: Bool? = nil,
        invitesEnabled: Bool? = nil,
        maxApiKeyExpiryDays: Int64? = nil,
        securityContact: Coder::Coder.Text<Email::Email.Address>? = nil,
        securityContacts: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        maxPatExpiryDays: Int64? = nil,
        maxServiceKeyExpiryDays: Int64? = nil,
        maxTracingKeyExpiryDays: Int64? = nil,
        scimGroupNameSeparator: String? = nil,
        llmAuthProxyEnabled: Bool? = nil,
        llmAuthProxyJwtAudience: String? = nil,
        ipAllowlist: [String]? = nil,
        disabledModelProviders: [String]? = nil,
        restrictBrowserSecrets: Bool? = nil,
        gatewayAutoModeApprovalEnabled: Bool? = nil,
        byocCreateSaasWorkspaceEnabled: Bool? = nil,
        llmAuthProxyAllowedUrls: [String]? = nil,
        topicSearchEnabled: Bool? = nil,
        ravenEnabled: Bool? = nil,
        engineEnabled: Bool? = nil,
        engineLcuSpendLimitMonthly: LangSmithContracts1.V1.Orgs.Current.Info.Request.Update.EngineLcuSpendLimitMonthly? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.OrganizationInfo {
        try await self.contract.v1.orgs.current.info.update(
            LangSmithContracts1.V1.Orgs.Current.Info.Request.Update(
                displayName: displayName,
                publicSharingDisabled: publicSharingDisabled,
                patCreationDisabled: patCreationDisabled,
                apiKeyCreationFromApiKeysEnabled: apiKeyCreationFromApiKeysEnabled,
                unshareAll: unshareAll,
                jitProvisioningEnabled: jitProvisioningEnabled,
                workspaceAdminCanInviteToOrg: workspaceAdminCanInviteToOrg,
                invitesEnabled: invitesEnabled,
                maxApiKeyExpiryDays: maxApiKeyExpiryDays,
                securityContact: securityContact,
                securityContacts: securityContacts,
                maxPatExpiryDays: maxPatExpiryDays,
                maxServiceKeyExpiryDays: maxServiceKeyExpiryDays,
                maxTracingKeyExpiryDays: maxTracingKeyExpiryDays,
                scimGroupNameSeparator: scimGroupNameSeparator,
                llmAuthProxyEnabled: llmAuthProxyEnabled,
                llmAuthProxyJwtAudience: llmAuthProxyJwtAudience,
                ipAllowlist: ipAllowlist,
                disabledModelProviders: disabledModelProviders,
                restrictBrowserSecrets: restrictBrowserSecrets,
                gatewayAutoModeApprovalEnabled: gatewayAutoModeApprovalEnabled,
                byocCreateSaasWorkspaceEnabled: byocCreateSaasWorkspaceEnabled,
                llmAuthProxyAllowedUrls: llmAuthProxyAllowedUrls,
                topicSearchEnabled: topicSearchEnabled,
                ravenEnabled: ravenEnabled,
                engineEnabled: engineEnabled,
                engineLcuSpendLimitMonthly: engineLcuSpendLimitMonthly
            )
        )
    }
}
