public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunRuleSpendLimitOutput: Hashable, Sendable, JSON.Coded {
        public var limitUsd: String
        public let window: LangSmith.RunRuleSpendLimitOutput.Window

        public init(limitUsd: String) {
            self.limitUsd = limitUsd
            self.window = .weekly
        }

        private init(limitUsd: String, window: LangSmith.RunRuleSpendLimitOutput.Window) {
            self.limitUsd = limitUsd
            self.window = window
        }
    }
}

extension LangSmith.RunRuleSpendLimitOutput.Window {
    public var description: String { rawValue }
}

extension LangSmith.RunRuleSpendLimitOutput {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case weekly
    }
}
