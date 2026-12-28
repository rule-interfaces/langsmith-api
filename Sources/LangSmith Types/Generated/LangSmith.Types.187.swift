public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardBreakpointLayoutOutput: Hashable, Sendable, JSON.Coded {
        public var rows: [LangSmith.DashboardLayoutRow]

        public init(rows: [LangSmith.DashboardLayoutRow]) {
            self.rows = rows
        }
    }
}
