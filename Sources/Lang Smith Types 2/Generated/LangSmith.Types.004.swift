public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimedeltaInput: Hashable, Sendable, JSON.Coded {
        public var days: Int64?
        public var hours: Int64?
        public var minutes: Int64?

        public init(days: Int64? = nil, hours: Int64? = nil, minutes: Int64? = nil) {
            self.days = days
            self.hours = hours
            self.minutes = minutes
        }
    }
}
