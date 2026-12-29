public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_9562
public import JSON
public import Lang_Smith_Contracts_3
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct Repos: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var repos: LangSmith.Path.V1.Repos { .init(contract: contract) }
}

extension LangSmith.Path.V1.Repos {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        pageSize: Int64? = nil,
        cursor: String? = nil,
        withLatestManifest: Bool? = nil,
        includeOwners: Bool? = nil,
        tenantHandle: String? = nil,
        tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        query: String? = nil,
        hasCommits: Bool? = nil,
        tags: [String]? = nil,
        isArchived: LangSmithContracts3.V1.Repos.Request.ListQuery.IsArchived? = nil,
        isPublic: LangSmithContracts3.V1.Repos.Request.ListQuery.IsPublic? = nil,
        upstreamRepoOwner: String? = nil,
        upstreamRepoHandle: String? = nil,
        tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        repoType: LangSmithContracts3.V1.Repos.Request.ListQuery.RepoType? = nil,
        repoTypes: [LangSmithContracts3.V1.Repos.Request.ListQuery.RepoTypes]? = nil,
        source: LangSmithContracts3.V1.Repos.Request.ListQuery.Source? = nil,
        sortField: LangSmithContracts3.V1.Repos.Request.ListQuery.SortField? = nil,
        sortDirection: String? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListReposResponse {
        try await self.contract.v1.repos.list(
            LangSmithContracts3.V1.Repos.Request.ListQuery(
                limit: limit,
                offset: offset,
                pageSize: pageSize,
                cursor: cursor,
                withLatestManifest: withLatestManifest,
                includeOwners: includeOwners,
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
                sortField: sortField,
                sortDirection: sortDirection
            )
        )
    }

    public func create(
        repoHandle: String,
        isPublic: Bool,
        tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        readme: String? = nil,
        tags: [String]? = nil,
        repoType: LangSmithContracts3.V1.Repos.Request.Create.RepoType? = nil,
        source: LangSmithContracts3.V1.Repos.Request.Create.Source? = nil,
        restrictedMode: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.CreateRepoResponse {
        try await self.contract.v1.repos.create(
            LangSmithContracts3.V1.Repos.Request.Create(
                repoHandle: repoHandle,
                isPublic: isPublic,
                tagValueIds: tagValueIds,
                description: description,
                readme: readme,
                tags: tags,
                repoType: repoType,
                source: source,
                restrictedMode: restrictedMode
            )
        ).body
    }

    public func delete(repoIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(LangSmith.Failure) -> JSON {
        try await self.contract.v1.repos.delete(LangSmithContracts3.V1.Repos.Request.DeleteQuery(repoIds: repoIds))
    }

    public func createReply(
        repoHandle: String,
        isPublic: Bool,
        tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        readme: String? = nil,
        tags: [String]? = nil,
        repoType: LangSmithContracts3.V1.Repos.Request.Create.RepoType? = nil,
        source: LangSmithContracts3.V1.Repos.Request.Create.Source? = nil,
        restrictedMode: Bool? = nil
    ) async throws(LangSmith.Failure) -> HTTP.Reply.Message<LangSmithContracts3.V1.Repos.Reply.CreateHeaders, LangSmith.CreateRepoResponse> {
        try await self.contract.v1.repos.create(
            LangSmithContracts3.V1.Repos.Request.Create(
                repoHandle: repoHandle,
                isPublic: isPublic,
                tagValueIds: tagValueIds,
                description: description,
                readme: readme,
                tags: tags,
                repoType: repoType,
                source: source,
                restrictedMode: restrictedMode
            )
        )
    }
}
