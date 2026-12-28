public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryFileEntry: Hashable, Sendable, JSON.Coded {
        public let type: LangSmith.DirectoryFileEntry.TypeValue
        public var content: String
        public var encoding: LangSmith.DirectoryFileEntry.Encoding?

        public init(content: String, encoding: LangSmith.DirectoryFileEntry.Encoding? = nil) {
            self.content = content
            self.encoding = encoding
            self.type = .file
        }

        private init(type: LangSmith.DirectoryFileEntry.TypeValue, content: String, encoding: LangSmith.DirectoryFileEntry.Encoding?) {
            self.type = type
            self.content = content
            self.encoding = encoding
        }
    }
}

extension LangSmith.DirectoryFileEntry.TypeValue {
    public var description: String { rawValue }
}

extension LangSmith.DirectoryFileEntry.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "utf-8": .utf8
            case "base64": .base64
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .utf8: "utf-8"
        case .base64: "base64"
        case .other(let value): value
        }
    }
}

extension LangSmith.DirectoryFileEntry {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

extension LangSmith.DirectoryFileEntry {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case base64
        case other(String)
    }
}
