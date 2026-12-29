public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current.Pat {
    public struct Revocation: Sendable {
        package let contract: LangSmithContracts.API
        package let patId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current.Pat {
    public var revocation: LangSmith.Path.V1.Orgs.Current.Pat.Revocation { .init(contract: contract, patId: patId) }
}

extension LangSmith.Path.V1.Orgs.Current.Pat.Revocation {
    public func create() async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse { try await self.contract.v1.orgs.current.personalAccessTokens.revocation.create(patId: self.patId) }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.orgs.current.personalAccessTokens.revocation.delete(patId: self.patId) }
}
