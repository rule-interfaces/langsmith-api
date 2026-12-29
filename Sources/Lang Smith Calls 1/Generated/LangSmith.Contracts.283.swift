public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.ApiKey {
    public struct Pat: Sendable {
        package let contract: LangSmithContracts.API
        package let patId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.ApiKey {
    public func pat(_ patId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ApiKey.Pat { .init(contract: contract, patId: patId) }
}

extension LangSmith.Path.V1.ApiKey.Pat {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse { try await self.contract.v1.apiKey.current.delete(patId: self.patId) }
}
