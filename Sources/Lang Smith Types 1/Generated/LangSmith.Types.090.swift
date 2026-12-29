public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsGetMcpVendorResponse: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var icon: String?
        public var name: String?
        public var providerId: String?
        public var settings: JSON?
        public var status: LangSmith.McpVendorsGetMcpVendorResponse.Status?
        public var vendorId: String?

        public init(
            description: String? = nil,
            icon: String? = nil,
            name: String? = nil,
            providerId: String? = nil,
            settings: JSON? = nil,
            status: LangSmith.McpVendorsGetMcpVendorResponse.Status? = nil,
            vendorId: String? = nil
        ) {
            self.description = description
            self.icon = icon
            self.name = name
            self.providerId = providerId
            self.settings = settings
            self.status = status
            self.vendorId = vendorId
        }
    }
}

extension LangSmith.McpVendorsGetMcpVendorResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension LangSmith.McpVendorsGetMcpVendorResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
