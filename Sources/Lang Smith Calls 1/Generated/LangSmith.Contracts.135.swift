public import Coder
public import IETF_RFC_9562
public import JSON
import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces {
    public struct Workspace: Sendable {
        package let contract: LangSmithContracts.API
        package let workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces {
    public func workspace(_ workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspaces.Workspace { .init(contract: contract, workspaceId: workspaceId) }
}

extension LangSmith.Path.V1.Workspaces.Workspace {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func claim() async throws(LangSmith.Failure) -> JSON { try await self.contract.v1.workspaces.pending.claim(workspaceId: self.workspaceId) }
}
