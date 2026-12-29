public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsThreadMessagePreview: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var type: LangSmith.ThreadsThreadMessagePreview.TypeValue?

        public init(content: String? = nil, type: LangSmith.ThreadsThreadMessagePreview.TypeValue? = nil) {
            self.content = content
            self.type = type
        }
    }
}

extension LangSmith.ThreadsThreadMessagePreview.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "human": .human
            case "ai": .ai
            case "system": .system
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .human: "human"
        case .ai: "ai"
        case .system: "system"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension LangSmith.ThreadsThreadMessagePreview {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case human
        case ai
        case system
        case tool
        case other(String)
    }
}
