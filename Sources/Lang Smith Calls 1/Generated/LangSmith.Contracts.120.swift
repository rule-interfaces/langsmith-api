public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1.Workspaces.Current.Tags {
    public struct Resource: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Tags {
    public var resource: LangSmith.Path.V1.Workspaces.Current.Tags.Resource { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Tags.Resource {
    public func list(
        resourceType: LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery.ResourceType,
        resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(LangSmith.Failure) -> [LangSmith.TagKeyWithValuesAndTaggings] {
        try await self.contract.v1.workspaces.current.tags.resource.list(LangSmithContracts1.V1.Workspaces.Current.Tags.Resource.Request.ListQuery(resourceType: resourceType, resourceId: resourceId))
    }
}
