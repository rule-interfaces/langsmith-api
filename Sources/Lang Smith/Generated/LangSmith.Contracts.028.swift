public import Lang_Smith_Calls_1
import Lang_Smith_Contracts_4
public import Lang_Smith_Types

extension LangSmith.Path.V1.Platform.Queue {
    public struct Identity: Sendable {
        package let contract: LangSmithContracts.API
        package let queueId: String
        package let identityId: String
    }
}

extension LangSmith.Path.V1.Platform.Queue {
    public func identity(_ identityId: String) -> LangSmith.Path.V1.Platform.Queue.Identity { .init(contract: contract, queueId: queueId, identityId: identityId) }
}

extension LangSmith.Path.V1.Platform.Queue.Identity {
    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.platform.annotationQueues.reviewers.delete(queueId: self.queueId, identityId: self.identityId) }
}
