public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomChartsSectionResponse: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var description: String?
        public var index: Int64?
        public var accessScope: LangSmith.CustomChartsSectionResponse.AccessScope?
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdBy: String?
        public var chartCount: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            title: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            description: String? = nil,
            index: Int64? = nil,
            accessScope: LangSmith.CustomChartsSectionResponse.AccessScope? = nil,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdBy: String? = nil,
            chartCount: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.title = title
            self.id = id
            self.description = description
            self.index = index
            self.accessScope = accessScope
            self.tenantId = tenantId
            self.createdBy = createdBy
            self.chartCount = chartCount
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
        }
    }
}

extension LangSmith.CustomChartsSectionResponse.AccessScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension LangSmith.CustomChartsSectionResponse {
    public enum AccessScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case workspace
        case other(String)
    }
}
