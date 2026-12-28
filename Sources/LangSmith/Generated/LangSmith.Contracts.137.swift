public import Coder
public import IETF_RFC_9562
public import LangSmith_Calls_1
import LangSmith_Contracts_3
public import LangSmith_Types
public import LangSmith_Types_1

extension LangSmith.Path.V1 {
    public struct ApiKeyStep: Sendable {
        package let contract: LangSmithContracts.API
        package let apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1 {
    public func apiKey(_ apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.ApiKeyStep { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension LangSmith.Path.V1.ApiKeyStep {
    public func delete() async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse { try await self.contract.v1.apiKey.delete(apiKeyId: self.apiKeyId) }
}
