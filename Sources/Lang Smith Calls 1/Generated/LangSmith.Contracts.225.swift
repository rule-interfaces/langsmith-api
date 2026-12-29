public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_2
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Runs.Item {
    public struct Share: Sendable {
        package let contract: LangSmithContracts.API
        package let runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Runs.Item {
    public var share: LangSmith.Path.V1.Runs.Item.Share { .init(contract: contract, runId: runId) }
}

extension LangSmith.Path.V1.Runs.Item.Share {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(LangSmith.Failure) -> LangSmith.RunShare? { try await self.contract.v1.runs.share.get(runId: self.runId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace() async throws(LangSmith.Failure) -> LangSmith.RunShare { try await self.contract.v1.runs.share.replace(runId: self.runId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.runs.share.delete(runId: self.runId) }
}
