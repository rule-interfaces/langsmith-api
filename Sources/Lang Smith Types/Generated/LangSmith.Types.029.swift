public import JSON
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    public enum RunStatsResponse: Hashable, Sendable, JSON.Coded {
        indirect case runStats(LangSmith.RunStats)
        indirect case object([String: LangSmith.RunStats])
        case other(JSON)
    }
}

extension LangSmith.RunStatsResponse {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .runStats(try LangSmith.RunStats.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.Dictionary(LangSmith.RunStats.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .runStats(let value): try LangSmith.RunStats.coder.json(value)
                case .object(let value): try JSON.Dictionary(LangSmith.RunStats.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
