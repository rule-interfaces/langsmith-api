public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfoSDKVersions: Hashable, Sendable, JSON.Coded {
        public var maxGoSdkVersion: String?
        public var maxJavaSdkVersion: String?
        public var maxJsSdkVersion: String?
        public var maxPythonSdkVersion: String?

        public init(maxGoSdkVersion: String? = nil, maxJavaSdkVersion: String? = nil, maxJsSdkVersion: String? = nil, maxPythonSdkVersion: String? = nil) {
            self.maxGoSdkVersion = maxGoSdkVersion
            self.maxJavaSdkVersion = maxJavaSdkVersion
            self.maxJsSdkVersion = maxJsSdkVersion
            self.maxPythonSdkVersion = maxPythonSdkVersion
        }
    }
}
