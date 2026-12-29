public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsResponse: Hashable, Sendable, JSON.Coded {
        public var tags: [LangSmith.TagCount]

        public init(tags: [LangSmith.TagCount]) {
            self.tags = tags
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRepoOwnersResponse: Hashable, Sendable, JSON.Coded {
        public var owners: [LangSmith.RepoOwner]

        public init(owners: [LangSmith.RepoOwner]) {
            self.owners = owners
        }
    }
}
