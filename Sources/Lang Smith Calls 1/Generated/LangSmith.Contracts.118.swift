public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current {
    public struct Taggings: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current {
    public var taggings: LangSmith.Path.V1.Workspaces.Current.Taggings { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Taggings {
    public func list(tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) -> [LangSmith.TaggingsResponse] {
        try await self.contract.v1.workspaces.current.taggings.list(LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.ListQuery(tagValueId: tagValueId))
    }

    public func create(
        tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        resourceType: LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create.ResourceType,
        resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(LangSmith.Failure) -> LangSmith.Tagging {
        try await self.contract.v1.workspaces.current.taggings.create(
            LangSmithContracts1.V1.Workspaces.Current.Taggings.Request.Create(tagValueId: tagValueId, resourceType: resourceType, resourceId: resourceId)
        )
    }
}
