public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerSessionsDeleteSessionsResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [LangSmith.TracerSessionsDeleteSessionStatus]

        public init(statuses: [LangSmith.TracerSessionsDeleteSessionStatus]) {
            self.statuses = statuses
        }
    }
}
