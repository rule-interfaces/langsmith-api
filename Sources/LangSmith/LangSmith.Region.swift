public import LangSmith_Types

extension LangSmith {
    public enum Region: Hashable, Sendable, CaseIterable {
        case us
        case eu
        case apac
        case aws
        case azure
    }
}
