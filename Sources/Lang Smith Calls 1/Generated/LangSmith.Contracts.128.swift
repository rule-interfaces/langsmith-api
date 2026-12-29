public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current.TagKey {
    public struct TagValues: Sendable {
        package let contract: LangSmithContracts.API
        package let tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKey {
    public var tagValues: LangSmith.Path.V1.Workspaces.Current.TagKey.TagValues { .init(contract: contract, tagKeyId: tagKeyId) }
}

extension LangSmith.Path.V1.Workspaces.Current.TagKey.TagValues {
    public func list() async throws(LangSmith.Failure) -> [LangSmith.TagValue] { try await self.contract.v1.workspaces.current.tagKeys.tagValues.list(tagKeyId: self.tagKeyId) }

    public func create(value: String, description: String? = nil) async throws(LangSmith.Failure) -> LangSmith.TagValue {
        try await self.contract.v1.workspaces.current.tagKeys.tagValues.create(
            tagKeyId: self.tagKeyId,
            LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Create(value: value, description: description)
        )
    }
}
