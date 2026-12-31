public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataPlanesDataPlaneIngressSettings: Hashable, Sendable, JSON.Coded {
        public var allowedSourceCidrs: [String]?

        public init(allowedSourceCidrs: [String]? = nil) {
            self.allowedSourceCidrs = allowedSourceCidrs
        }
    }
}
