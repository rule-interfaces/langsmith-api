public import JSON
public import Lang_Smith_Types_1

extension LangSmith {
    public enum DirectoryDirectoryEntryInput: Hashable, Sendable, JSON.Coded {
        indirect case directoryFileEntry(LangSmith.DirectoryFileEntry)
        indirect case directoryAgentEntryInput(LangSmith.DirectoryAgentEntryInput)
        indirect case directorySkillEntryInput(LangSmith.DirectorySkillEntryInput)
        case other(JSON)
    }
}

extension LangSmith.DirectoryDirectoryEntryInput {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("file") { return .directoryFileEntry(try LangSmith.DirectoryFileEntry.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent") { return .directoryAgentEntryInput(try LangSmith.DirectoryAgentEntryInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill") { return .directorySkillEntryInput(try LangSmith.DirectorySkillEntryInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directoryFileEntry(let value): try LangSmith.DirectoryFileEntry.coder.json(value)
                case .directoryAgentEntryInput(let value): try LangSmith.DirectoryAgentEntryInput.coder.json(value)
                case .directorySkillEntryInput(let value): try LangSmith.DirectorySkillEntryInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
