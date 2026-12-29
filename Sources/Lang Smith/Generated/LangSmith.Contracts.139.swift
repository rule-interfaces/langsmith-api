public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.ServiceAccount {
    public struct FederationRules: Sendable {
        package let contract: LangSmithContracts.API
        package let serviceAccountId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ServiceAccount {
    public var federationRules: LangSmith.Path.V1.ServiceAccount.FederationRules { .init(contract: contract, serviceAccountId: serviceAccountId) }
}

extension LangSmith.Path.V1.ServiceAccount.FederationRules {
    public func list(pageSize: Int64? = nil, cursor: String? = nil) async throws(LangSmith.Failure) -> LangSmith.FederationRuleList {
        try await self.contract.v1.serviceAccounts.federationRules.list(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.ListQuery(pageSize: pageSize, cursor: cursor)
        )
    }

    public func create(
        displayName: String,
        oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        subject: String,
        claims: [String: String]? = nil,
        isEnabled: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FederationRule {
        try await self.contract.v1.serviceAccounts.federationRules.create(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Create(
                displayName: displayName,
                oidcIntegrationId: oidcIntegrationId,
                subject: subject,
                claims: claims,
                isEnabled: isEnabled
            )
        ).body
    }

    public func createReply(
        displayName: String,
        oidcIntegrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        subject: String,
        claims: [String: String]? = nil,
        isEnabled: Bool? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.ServiceAccounts.FederationRules.Reply.CreateHeaders, LangSmith.FederationRule> {
        try await self.contract.v1.serviceAccounts.federationRules.create(
            serviceAccountId: self.serviceAccountId,
            LangSmithContracts3.V1.ServiceAccounts.FederationRules.Request.Create(
                displayName: displayName,
                oidcIntegrationId: oidcIntegrationId,
                subject: subject,
                claims: claims,
                isEnabled: isEnabled
            )
        )
    }
}
