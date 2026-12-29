public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgreementAnswer: Hashable, Sendable, JSON.Coded {
        public var score: Double?
        public var scores: [Double]?
        public var value: String?
        public var values: [String]?

        public init(score: Double? = nil, scores: [Double]? = nil, value: String? = nil, values: [String]? = nil) {
            self.score = score
            self.scores = scores
            self.value = value
            self.values = values
        }
    }
}
