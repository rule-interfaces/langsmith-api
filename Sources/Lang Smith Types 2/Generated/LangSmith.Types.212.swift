public import JSON
public import Lang_Smith_Types_1

extension LangSmith {
    public enum DirectoryDirectorySelector: Hashable, Sendable, JSON.Coded {
        indirect case directoryLatestSelector(LangSmith.DirectoryLatestSelector)
        indirect case directoryCommitSelector(LangSmith.DirectoryCommitSelector)
        case other(JSON)
    }
}

extension LangSmith.DirectoryDirectorySelector {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("COMMIT") { return .directoryCommitSelector(try LangSmith.DirectoryCommitSelector.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("LATEST") { return .directoryLatestSelector(try LangSmith.DirectoryLatestSelector.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directoryLatestSelector(let value): try LangSmith.DirectoryLatestSelector.coder.json(value)
                case .directoryCommitSelector(let value): try LangSmith.DirectoryCommitSelector.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
