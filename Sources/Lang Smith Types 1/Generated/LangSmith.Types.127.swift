import Coder_Macros
public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotocoreS3Config: Hashable, Sendable, JSON.Coded {
        public var addressingStyle: LangSmith.BotocoreS3Config.AddressingStyle?
        public var useAccelerateEndpoint: Bool?
        public var payloadSigningEnabled: Bool?
        @Named("us_east_1_regional_endpoint")
        public var usEast1RegionalEndpoint: LangSmith.BotocoreS3Config.UsEast1RegionalEndpoint?

        public init(
            addressingStyle: LangSmith.BotocoreS3Config.AddressingStyle? = nil,
            useAccelerateEndpoint: Bool? = nil,
            payloadSigningEnabled: Bool? = nil,
            usEast1RegionalEndpoint: LangSmith.BotocoreS3Config.UsEast1RegionalEndpoint? = nil
        ) {
            self.addressingStyle = addressingStyle
            self.useAccelerateEndpoint = useAccelerateEndpoint
            self.payloadSigningEnabled = payloadSigningEnabled
            self.usEast1RegionalEndpoint = usEast1RegionalEndpoint
        }
    }
}

extension LangSmith.BotocoreS3Config.AddressingStyle {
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

extension LangSmith.BotocoreS3Config.UsEast1RegionalEndpoint {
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

extension LangSmith.BotocoreS3Config {
    public enum AddressingStyle: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case virtual
        case path
        case other(String)
    }
}

extension LangSmith.BotocoreS3Config {
    public enum UsEast1RegionalEndpoint: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case regional
        case legacy
        case other(String)
    }
}
