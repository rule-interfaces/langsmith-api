public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Organization {
    public struct Deletion: Sendable {
        package let contract: LangSmithContracts.API
        package let organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Organization {
    public var deletion: LangSmith.Path.V1.Organization.Deletion { .init(contract: contract, organizationId: organizationId) }
}

extension LangSmith.Path.V1.Organization.Deletion {
    public func get() async throws(LangSmith.Failure) -> LangSmith.OrganizationDeletion { try await self.contract.v1.orgs.deletion.get(organizationId: self.organizationId) }
}
