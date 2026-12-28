public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeedbackFormulaWeightedVariable: Hashable, Sendable, JSON.Coded {
        public let partType: LangSmith.FeedbackFormulaWeightedVariable.PartType
        public var weight: Double
        public var key: String

        public init(weight: Double, key: String) {
            self.weight = weight
            self.key = key
            self.partType = .weightedKey
        }

        private init(partType: LangSmith.FeedbackFormulaWeightedVariable.PartType, weight: Double, key: String) {
            self.partType = partType
            self.weight = weight
            self.key = key
        }
    }
}

extension LangSmith.FeedbackFormulaWeightedVariable.PartType {
    public var description: String { rawValue }
}

extension LangSmith.FeedbackFormulaWeightedVariable {
    public enum PartType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case weightedKey = "weighted_key"
    }
}
