public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct TagKey: Sendable {
        package let contract: LangSmithContracts.API
        package let tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public func tagKey(_ tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspaces.Current.TagKey { .init(contract: contract, tagKeyId: tagKeyId) }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKey {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TagKey { try await self.contract.v1.workspaces.current.tagKeys.get(tagKeyId: self.tagKeyId) }

    public func update(key: String? = nil, description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TagKey {
        try await self.contract.v1.workspaces.current.tagKeys.update(tagKeyId: self.tagKeyId, LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Update(key: key, description: description))
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.workspaces.current.tagKeys.delete(tagKeyId: self.tagKeyId) }
}
