public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GranularUsageResponse: Hashable, Sendable, JSON.Coded {
        public var stride: LangSmith.GranularUsageStride
        public var usage: [LangSmith.GranularUsageRecord]

        public init(stride: LangSmith.GranularUsageStride, usage: [LangSmith.GranularUsageRecord]) {
            self.stride = stride
            self.usage = usage
        }
    }
}
