public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Repos {
    public struct Tags: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Repos {
    public var tags: LangSmith.Path.V1.Repos.Tags { .init(contract: contract) }
}

extension LangSmith.Path.V1.Repos.Tags {
    public func get(
        tenantHandle: String? = nil,
        tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        query: String? = nil,
        hasCommits: Bool? = nil,
        tags: [String]? = nil,
        isArchived: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsArchived? = nil,
        isPublic: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.IsPublic? = nil,
        upstreamRepoOwner: String? = nil,
        upstreamRepoHandle: String? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        repoType: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoType? = nil,
        repoTypes: [LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.RepoTypes]? = nil,
        source: LangSmithContracts3.V1.Repos.Tags.Request.GetQuery.Source? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListTagsResponse {
        try await self.contract.v1.repos.tags.get(
            LangSmithContracts3.V1.Repos.Tags.Request.GetQuery(
                tenantHandle: tenantHandle,
                tenantId: tenantId,
                query: query,
                hasCommits: hasCommits,
                tags: tags,
                isArchived: isArchived,
                isPublic: isPublic,
                upstreamRepoOwner: upstreamRepoOwner,
                upstreamRepoHandle: upstreamRepoHandle,
                tagValueId: tagValueId,
                repoType: repoType,
                repoTypes: repoTypes,
                source: source,
                limit: limit,
                offset: offset
            )
        )
    }
}
