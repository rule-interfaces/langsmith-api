public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current.TagKey {
    public struct TagValue: Sendable {
        package let contract: LangSmithContracts.API
        package let tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKey {
    public func tagValue(_ tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> LangSmith.Path.V1.Workspaces.Current.TagKey.TagValue {
        .init(contract: contract, tagKeyId: tagKeyId, tagValueId: tagValueId)
    }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKey.TagValue {
    public func get() async throws(LangSmith.Failure) -> LangSmith.TagValue {
        try await self.contract.v1.workspaces.current.tagKeys.tagValues.get(tagKeyId: self.tagKeyId, tagValueId: self.tagValueId)
    }

    public func update(value: String? = nil, description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TagValue {
        try await self.contract.v1.workspaces.current.tagKeys.tagValues.update(
            tagKeyId: self.tagKeyId,
            tagValueId: self.tagValueId,
            LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Update(value: value, description: description)
        )
    }

    public func delete() async throws(LangSmith.Failure) { try await self.contract.v1.workspaces.current.tagKeys.tagValues.delete(tagKeyId: self.tagKeyId, tagValueId: self.tagValueId) }
}
