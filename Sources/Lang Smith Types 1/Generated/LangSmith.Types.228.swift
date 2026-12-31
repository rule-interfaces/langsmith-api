import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingBotocoreS3Config: Hashable, Sendable, JSON.Coded {
        public var addressingStyle: LangSmith.ListingBotocoreS3Config.AddressingStyle?
        public var payloadSigningEnabled: Bool?
        @Named("us_east_1_regional_endpoint")
        public var usEast1RegionalEndpoint: LangSmith.ListingBotocoreS3Config.UsEast1RegionalEndpoint?
        public var useAccelerateEndpoint: Bool?

        public init(
            addressingStyle: LangSmith.ListingBotocoreS3Config.AddressingStyle? = nil,
            payloadSigningEnabled: Bool? = nil,
            usEast1RegionalEndpoint: LangSmith.ListingBotocoreS3Config.UsEast1RegionalEndpoint? = nil,
            useAccelerateEndpoint: Bool? = nil
        ) {
            self.addressingStyle = addressingStyle
            self.payloadSigningEnabled = payloadSigningEnabled
            self.usEast1RegionalEndpoint = usEast1RegionalEndpoint
            self.useAccelerateEndpoint = useAccelerateEndpoint
        }
    }
}

extension LangSmith.ListingBotocoreS3Config.AddressingStyle {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "virtual": .virtual
            case "path": .path
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .virtual: "virtual"
        case .path: "path"
        case .other(let value): value
        }
    }
}

extension LangSmith.ListingBotocoreS3Config.UsEast1RegionalEndpoint {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "regional": .regional
            case "legacy": .legacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .regional: "regional"
        case .legacy: "legacy"
        case .other(let value): value
        }
    }
}

extension LangSmith.ListingBotocoreS3Config {
    public enum AddressingStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case virtual
        case path
        case other(String)
    }
}

extension LangSmith.ListingBotocoreS3Config {
    public enum UsEast1RegionalEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regional
        case legacy
        case other(String)
    }
}
