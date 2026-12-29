public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Members {
    public struct PersonalAccessTokens: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Orgs.Current.Members {
    public var personalAccessTokens: LangSmith.Path.V1.Orgs.Current.Members.PersonalAccessTokens { .init(contract: contract) }
}

extension LangSmith.Path.V1.Orgs.Current.Members.PersonalAccessTokens {
    public func list(workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil) async throws(LangSmith.Failure) -> [LangSmith.APIKeyGetResponse] {
        try await self.contract.v1.orgs.current.members.personalAccessTokens.list(LangSmithContracts1.V1.Orgs.Current.Members.PersonalAccessTokens.Request.ListQuery(workspaceIds: workspaceIds))
    }
}
