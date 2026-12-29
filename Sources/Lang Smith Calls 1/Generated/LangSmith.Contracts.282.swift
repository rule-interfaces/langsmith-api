public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ApiKey {
    public struct Current: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.ApiKey {
    public var current: LangSmith.Path.V1.ApiKey.Current { .init(contract: contract) }
}

extension LangSmith.Path.V1.ApiKey.Current {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(LangSmith.Failure) -> [LangSmith.APIKeyGetResponse] { try await self.contract.v1.apiKey.current.list() }

    public func create(
        description: String? = nil,
        readOnly: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        workspaces: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        defaultWorkspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.APIKeyCreateResponse {
        try await self.contract.v1.apiKey.current.create(
            LangSmithContracts3.V1.ApiKey.Current.Request.Create(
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
