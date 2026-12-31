public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GatewayPoliciesSpendUsage: Hashable, Sendable, JSON.Coded {
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var providers: [String]?
        public var scope: String?
        public var spendUsd: Double?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var window: String?

        public init(
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            providers: [String]? = nil,
            scope: String? = nil,
            spendUsd: Double? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            window: String? = nil
        ) {
            self.endTime = endTime
            self.providers = providers
            self.scope = scope
            self.spendUsd = spendUsd
            self.startTime = startTime
            self.window = window
        }
    }
}
