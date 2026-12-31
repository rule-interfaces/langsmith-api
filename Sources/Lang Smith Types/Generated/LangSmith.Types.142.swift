public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardLayoutBreakpointsInput: Hashable, Sendable, JSON.Coded {
        public var sm: LangSmith.DashboardBreakpointLayoutInput
        public var md: LangSmith.DashboardBreakpointLayoutInput

        public init(sm: LangSmith.DashboardBreakpointLayoutInput, md: LangSmith.DashboardBreakpointLayoutInput) {
            self.sm = sm
            self.md = md
        }
    }
}
