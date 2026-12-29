public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import Lang_Smith_Calls_1
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Organization: Sendable {
        package let contract: LangSmithContracts.API
        package let organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func organization(_ organizationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension LangSmith.Path.V1.Organization {
    public func delete() async throws(LangSmith.Failure) { _ = try await self.contract.v1.orgs.delete(organizationId: self.organizationId) }

    public func deleteReply() async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts1.V1.Orgs.Reply.DeleteHeaders, HTTP.Reply.Nothing> {
        try await self.contract.v1.orgs.delete(organizationId: self.organizationId)
    }
}
