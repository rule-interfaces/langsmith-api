public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartsRequestBase: Hashable, Sendable, JSON.Coded {
        public var timezone: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var stride: LangSmith.TimedeltaInput?
        public var omitData: Bool?

        public init(
            timezone: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            stride: LangSmith.TimedeltaInput? = nil,
            omitData: Bool? = nil
        ) {
            self.timezone = timezone
            self.startTime = startTime
            self.endTime = endTime
            self.stride = stride
            self.omitData = omitData
        }
    }
}
