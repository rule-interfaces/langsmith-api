public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiNetworkActivity: Hashable, Sendable, JSON.Coded {
        public var activityId: String?
        public var activityVersion: Int64?
        public var aggregationCount: Int64?
        public var aggregationUnit: String?
        public var authVerdict: String?
        public var byteScope: String?
        public var bytesReceived: Int64?
        public var bytesSent: Int64?
        public var decisions: [LangSmith.SandboxapiNetworkDecision]?
        public var destinationHost: String?
        public var destinationIp: String?
        public var destinationPort: Int64?
        public var direction: String?
        public var dnsQueryType: Int64?
        public var dnsResponseCode: Int64?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var eventId: String?
        public var failureReason: String?
        public var guestReported: Bool?
        public var httpStatus: Int64?
        public var method: String?
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var outcome: String?
        public var parentActivityId: String?
        public var policyVerdict: String?
        public var producerId: String?
        public var producerSequence: Int64?
        public var `protocol`: String?
        public var responseOrigin: String?
        public var servicePort: Int64?
        public var source: String?
        public var sources: [String]?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: String?

        public init(
            activityId: String? = nil,
            activityVersion: Int64? = nil,
            aggregationCount: Int64? = nil,
            aggregationUnit: String? = nil,
            authVerdict: String? = nil,
            byteScope: String? = nil,
            bytesReceived: Int64? = nil,
            bytesSent: Int64? = nil,
            decisions: [LangSmith.SandboxapiNetworkDecision]? = nil,
            destinationHost: String? = nil,
            destinationIp: String? = nil,
            destinationPort: Int64? = nil,
            direction: String? = nil,
            dnsQueryType: Int64? = nil,
            dnsResponseCode: Int64? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            eventId: String? = nil,
            failureReason: String? = nil,
            guestReported: Bool? = nil,
            httpStatus: Int64? = nil,
            method: String? = nil,
            observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            outcome: String? = nil,
            parentActivityId: String? = nil,
            policyVerdict: String? = nil,
            producerId: String? = nil,
            producerSequence: Int64? = nil,
            protocol: String? = nil,
            responseOrigin: String? = nil,
            servicePort: Int64? = nil,
            source: String? = nil,
            sources: [String]? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: String? = nil
        ) {
            self.activityId = activityId
            self.activityVersion = activityVersion
            self.aggregationCount = aggregationCount
            self.aggregationUnit = aggregationUnit
            self.authVerdict = authVerdict
            self.byteScope = byteScope
            self.bytesReceived = bytesReceived
            self.bytesSent = bytesSent
            self.decisions = decisions
            self.destinationHost = destinationHost
            self.destinationIp = destinationIp
            self.destinationPort = destinationPort
            self.direction = direction
            self.dnsQueryType = dnsQueryType
            self.dnsResponseCode = dnsResponseCode
            self.endedAt = endedAt
            self.eventId = eventId
            self.failureReason = failureReason
            self.guestReported = guestReported
            self.httpStatus = httpStatus
            self.method = method
            self.observedAt = observedAt
            self.outcome = outcome
            self.parentActivityId = parentActivityId
            self.policyVerdict = policyVerdict
            self.producerId = producerId
            self.producerSequence = producerSequence
            self.`protocol` = `protocol`
            self.responseOrigin = responseOrigin
            self.servicePort = servicePort
            self.source = source
            self.sources = sources
            self.startedAt = startedAt
            self.visibility = visibility
        }
    }
}
