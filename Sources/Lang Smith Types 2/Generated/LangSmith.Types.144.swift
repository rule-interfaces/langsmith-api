public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretConfig: Hashable, Sendable, JSON.Coded {
        public var hostPattern: String
        public var source: LangSmith.SecretConfig.Source
        public var headerName: String?
        public var headerValueTemplate: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            hostPattern: String,
            source: LangSmith.SecretConfig.Source,
            headerName: String? = nil,
            headerValueTemplate: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.hostPattern = hostPattern
            self.source = source
            self.headerName = headerName
            self.headerValueTemplate = headerValueTemplate
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.SecretConfig.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "CUSTOM": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .custom: "CUSTOM"
        case .other(let value): value
        }
    }
}

extension LangSmith.SecretConfig {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case custom
        case other(String)
    }
}
