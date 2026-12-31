public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutInput: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var breakpoints: LangSmith.DashboardLayoutBreakpointsInput

        public init(version: Int64, breakpoints: LangSmith.DashboardLayoutBreakpointsInput) {
            self.version = version
            self.breakpoints = breakpoints
        }
    }
}
