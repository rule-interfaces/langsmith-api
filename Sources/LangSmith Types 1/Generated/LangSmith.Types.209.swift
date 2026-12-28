public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsSharedUsers: Hashable, Sendable, JSON.Coded {
        public var read: [String]?
        public var run: [String]?
        public var update: [String]?
        public var write: [String]?

        public init(read: [String]? = nil, run: [String]? = nil, update: [String]? = nil, write: [String]? = nil) {
            self.read = read
            self.run = run
            self.update = update
            self.write = write
        }
    }
}
