public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.Orgs.Current {
    public struct TracingKey: Sendable {
        package let contract: LangSmithContracts.API
        package let apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Orgs.Current {
    public func tracingKey(_ apiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Orgs.Current.TracingKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension LangSmith.Path.V1.Orgs.Current.TracingKey {
    public func get() async throws(LangSmith.Failure) -> LangSmith.APIKeyGetResponse { try await self.contract.v1.orgs.current.tracingKeys.get(apiKeyId: self.apiKeyId) }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.orgs.current.tracingKeys.delete(apiKeyId: self.apiKeyId) }
}
