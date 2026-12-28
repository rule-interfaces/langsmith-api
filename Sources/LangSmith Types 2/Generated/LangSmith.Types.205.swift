public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFActor: Hashable, Sendable, JSON.Coded {
        public var user: LangSmith.OCSFUser

        public init(user: LangSmith.OCSFUser) {
            self.user = user
        }
    }
}
