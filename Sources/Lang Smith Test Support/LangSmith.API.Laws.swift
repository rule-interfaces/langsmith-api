public import Lang_Smith

extension LangSmith.API {
    public enum Laws {}
}

extension LangSmith.API.Laws {
    public static func reads(_ call: LangSmith.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: LangSmith.API.router)
    }
}
