public import Coder
public import IETF_RFC_9562
public import JSON
import LangSmith_Contracts_1
public import LangSmith_Types

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Tagging: Sendable {
        package let contract: LangSmithContracts.API
        package let taggingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public func tagging(_ taggingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspaces.Current.Tagging { .init(contract: contract, taggingId: taggingId) }
}

extension LangSmith.Path.V1.Workspaces.Current.Tagging {
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.workspaces.current.taggings.delete(taggingId: self.taggingId) }
}
