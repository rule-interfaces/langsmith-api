public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LikeRepoResponse: Hashable, Sendable, JSON.Coded {
        public var likes: Int64

        public init(likes: Int64) {
            self.likes = likes
        }
    }
}
