public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces.Pending {
    public struct Item: Sendable {
        package let contract: LangSmithContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces.Pending {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspaces.Pending.Item { .init(contract: contract, id: id) }
}

extension LangSmith.Path.V1.Workspaces.Pending.Item {
    public func delete() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.workspaces.pending.delete(id: self.id) }
}
