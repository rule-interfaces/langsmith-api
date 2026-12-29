public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs {
    public struct Organization: Sendable {
        package let contract: LangSmithContracts.API
        package let organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs {
    public func organization(_ organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension LangSmith.Path.V1.Orgs.Organization {
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.orgs.pending.delete(organizationId: self.organizationId) }

    public func claim() async throws(LangSmith.Failure) -> LangSmith.Identity { try await self.contract.v1.orgs.pending.claim(organizationId: self.organizationId) }
}
