public import JSON
public import Lang_Smith_Types_1

extension LangSmith {
    public enum DirectoryDirectoryEntryOutput: Hashable, Sendable, JSON.Coded {
        indirect case directoryFileEntry(LangSmith.DirectoryFileEntry)
        indirect case directoryAgentEntryOutput(LangSmith.DirectoryAgentEntryOutput)
        indirect case directorySkillEntryOutput(LangSmith.DirectorySkillEntryOutput)
        case other(JSON)
    }
}

extension LangSmith.DirectoryDirectoryEntryOutput {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("agent") { return .directoryAgentEntryOutput(try LangSmith.DirectoryAgentEntryOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill") { return .directorySkillEntryOutput(try LangSmith.DirectorySkillEntryOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .directoryFileEntry(try LangSmith.DirectoryFileEntry.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .directoryFileEntry(let value): try LangSmith.DirectoryFileEntry.coder.json(value)
                case .directoryAgentEntryOutput(let value): try LangSmith.DirectoryAgentEntryOutput.coder.json(value)
                case .directorySkillEntryOutput(let value): try LangSmith.DirectorySkillEntryOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
