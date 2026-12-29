public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct PersonalAccessTokens: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public var personalAccessTokens: LangSmith.Path.V1.Orgs.Current.PersonalAccessTokens { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.PersonalAccessTokens {
    public func list(workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> [LangSmith.APIKeyGetResponse] {
        try await self.contract.v1.orgs.current.personalAccessTokens.list(LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Request.ListQuery(workspaceIds: workspaceIds))
    }

    public func create(
        description: String? = nil,
        readOnly: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.APIKeyCreateResponse {
        try await self.contract.v1.orgs.current.personalAccessTokens.create(
            LangSmithContracts1.V1.Orgs.Current.PersonalAccessTokens.Request.Create(
                description: description,
                readOnly: readOnly,
                expiresAt: expiresAt,
                workspaces: workspaces,
                roleId: roleId,
                orgRoleId: orgRoleId,
                defaultWorkspaceId: defaultWorkspaceId
            )
        )
    }
}
