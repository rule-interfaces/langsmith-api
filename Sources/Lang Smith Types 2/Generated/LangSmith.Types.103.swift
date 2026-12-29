public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsCreateThreadOptions: Hashable, Sendable, JSON.Coded {
        public var shouldProvisionSandbox: Bool?
        public var testRun: Bool?

        public init(shouldProvisionSandbox: Bool? = nil, testRun: Bool? = nil) {
            self.shouldProvisionSandbox = shouldProvisionSandbox
            self.testRun = testRun
        }
    }
}
