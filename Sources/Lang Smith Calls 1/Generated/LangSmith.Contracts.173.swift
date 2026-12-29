public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Orgs.Current.Role {
    public struct Restriction: Sendable {
        package let contract: LangSmithContracts.API
        package let roleId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current.Role {
    public var restriction: LangSmith.Path.V1.Orgs.Current.Role.Restriction { .init(contract: contract, roleId: roleId) }
}

extension LangSmith.Path.V1.Orgs.Current.Role.Restriction {
    public func replace(isRestricted: Bool) async throws(LangSmith.Failure) -> LangSmith.Role {
        try await self.contract.v1.orgs.current.roles.restriction.replace(roleId: self.roleId, LangSmithContracts1.V1.Orgs.Current.Roles.Restriction.Request.Replace(isRestricted: isRestricted))
    }
}
