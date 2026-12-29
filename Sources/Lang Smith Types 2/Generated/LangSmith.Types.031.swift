public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunRuleSpendLimitInput: Hashable, Sendable, JSON.Coded {
        public var limitUsd: LangSmith.RunRuleSpendLimitInput.LimitUsd
        public let window: LangSmith.RunRuleSpendLimitInput.Window

        public init(limitUsd: LangSmith.RunRuleSpendLimitInput.LimitUsd) {
            self.limitUsd = limitUsd
            self.window = .weekly
        }

        private init(limitUsd: LangSmith.RunRuleSpendLimitInput.LimitUsd, window: LangSmith.RunRuleSpendLimitInput.Window) {
            self.limitUsd = limitUsd
            self.window = window
        }
    }
}

extension LangSmith.RunRuleSpendLimitInput.LimitUsd {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.RunRuleSpendLimitInput.Window {
    public var description: String { rawValue }
}

extension LangSmith.RunRuleSpendLimitInput {
    public enum LimitUsd: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmith.RunRuleSpendLimitInput {
    public enum Window: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case weekly
    }
}
