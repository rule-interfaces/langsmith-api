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
    public struct ProductfeedbackProductFeedback: Hashable, Sendable, JSON.Coded {
        public var category: LangSmith.ProductfeedbackProductFeedback.Category
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var message: String
        public var source: LangSmith.ProductfeedbackProductFeedback.Source
        public var client: LangSmith.ProductfeedbackClientContext?

        public init(
            category: LangSmith.ProductfeedbackProductFeedback.Category,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            message: String,
            source: LangSmith.ProductfeedbackProductFeedback.Source,
            client: LangSmith.ProductfeedbackClientContext? = nil
        ) {
            self.category = category
            self.createdAt = createdAt
            self.id = id
            self.message = message
            self.source = source
            self.client = client
        }
    }
}

extension LangSmith.ProductfeedbackProductFeedback.Category {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUG": .bug
            case "FEATURE_REQUEST": .featureRequest
            case "USABILITY": .usability
            case "DOCUMENTATION": .documentation
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bug: "BUG"
        case .featureRequest: "FEATURE_REQUEST"
        case .usability: "USABILITY"
        case .documentation: "DOCUMENTATION"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension LangSmith.ProductfeedbackProductFeedback.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LANGSMITH_CLI": .langsmithCli
            case "LANGSMITH_MCP": .langsmithMcp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .langsmithCli: "LANGSMITH_CLI"
        case .langsmithMcp: "LANGSMITH_MCP"
        case .other(let value): value
        }
    }
}

extension LangSmith.ProductfeedbackProductFeedback {
    public enum Category: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bug
        case featureRequest
        case usability
        case documentation
        case other
        case otherValue(String)
    }
}

extension LangSmith.ProductfeedbackProductFeedback {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case langsmithCli
        case langsmithMcp
        case other(String)
    }
}
