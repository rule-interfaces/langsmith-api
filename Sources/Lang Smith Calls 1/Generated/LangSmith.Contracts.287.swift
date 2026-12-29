public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct ServiceAccounts: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var serviceAccounts: LangSmith.Path.V1.ServiceAccounts { .init(contract: contract) }
}

extension LangSmith.Path.V1.ServiceAccounts {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.ServiceAccount] { try await self.contract.v1.serviceAccounts.list() }

    public func create(
        name: String,
        workspaces: LangSmithContracts3.V1.ServiceAccounts.Request.Create.Workspaces? = nil,
        roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        orgRoleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ServiceAccountDetail {
        try await self.contract.v1.serviceAccounts.create(LangSmithContracts3.V1.ServiceAccounts.Request.Create(name: name, workspaces: workspaces, roleId: roleId, orgRoleId: orgRoleId))
    }
}
