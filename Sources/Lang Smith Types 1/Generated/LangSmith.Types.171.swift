public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsFileEntry: Hashable, Sendable, JSON.Coded {
        public var commitId: String?
        public var content: String?
        public var encoding: LangSmith.AgentsFileEntry.Encoding?
        public var repoHandle: String?
        public var type: LangSmith.AgentsFileEntry.TypeValue?

        public init(commitId: String? = nil, content: String? = nil, encoding: LangSmith.AgentsFileEntry.Encoding? = nil, repoHandle: String? = nil, type: LangSmith.AgentsFileEntry.TypeValue? = nil) {
            self.commitId = commitId
            self.content = content
            self.encoding = encoding
            self.repoHandle = repoHandle
            self.type = type
        }
    }
}

extension LangSmith.AgentsFileEntry.Encoding {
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

extension LangSmith.AgentsFileEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "skill": .skill
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .skill: "skill"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsFileEntry {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case utf8
        case base64
        case other(String)
    }
}

extension LangSmith.AgentsFileEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case skill
        case other(String)
    }
}
