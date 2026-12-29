public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutOutput: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var breakpoints: LangSmith.DashboardLayoutBreakpointsOutput

        public init(version: Int64, breakpoints: LangSmith.DashboardLayoutBreakpointsOutput) {
            self.version = version
            self.breakpoints = breakpoints
        }
    }
}
