public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutBreakpointsOutput: Hashable, Sendable, JSON.Coded {
        public var sm: LangSmith.DashboardBreakpointLayoutOutput
        public var md: LangSmith.DashboardBreakpointLayoutOutput

        public init(sm: LangSmith.DashboardBreakpointLayoutOutput, md: LangSmith.DashboardBreakpointLayoutOutput) {
            self.sm = sm
            self.md = md
        }
    }
}
