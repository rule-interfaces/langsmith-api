public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Runs.Group {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> LangSmith.RunGroupStats
        }
    }
}

extension LangSmithContracts2.V1.Runs.Group.Stats: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Group.Stats.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs/group/stats"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Runs.Group.Stats {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Runs.Group.Stats.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let groupBy: LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction.GroupBy
        public var filter: String?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var offset: Int64?
        public var limit: Int64?

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            filter: String? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.sessionId = sessionId
            self.filter = filter
            self.startTime = startTime
            self.endTime = endTime
            self.offset = offset
            self.limit = limit
            self.groupBy = .conversation
        }

        private init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            groupBy: LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction.GroupBy,
            filter: String?,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            offset: Int64?,
            limit: Int64?
        ) {
            self.sessionId = sessionId
            self.groupBy = groupBy
            self.filter = filter
            self.startTime = startTime
            self.endTime = endTime
            self.offset = offset
            self.limit = limit
        }
    }
}

extension LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction.GroupBy {
    public var description: String { rawValue }
}

extension LangSmithContracts2.V1.Runs.Group.Stats.RequestValues.CallAsFunction {
    public enum GroupBy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case conversation
    }
}
