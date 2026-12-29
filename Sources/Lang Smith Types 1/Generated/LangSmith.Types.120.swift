public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentProgress: Hashable, Sendable, JSON.Coded {
        public var expectedRunCount: Int64
        public var runProgress: Double
        public var evaluatorProgress: [String: Double]

        public init(expectedRunCount: Int64, runProgress: Double, evaluatorProgress: [String: Double]) {
            self.expectedRunCount = expectedRunCount
            self.runProgress = runProgress
            self.evaluatorProgress = evaluatorProgress
        }
    }
}
