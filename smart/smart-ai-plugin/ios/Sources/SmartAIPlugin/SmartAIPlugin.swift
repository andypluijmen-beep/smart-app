// SMART on-device AI plugin. Written 8 Dec 2026. NOT compiled and NOT tested yet: the first GitHub build is the test.
// Capacitor plugin "SmartAI" with one method: ask({question, context, lang}) -> {answer}.
// Uses Apple's on-device model (FoundationModels). Nothing leaves the phone. On devices without Apple Intelligence
// the plugin reports unavailable and the web app keeps using the fixed "Stap voor stap" flows.
import Foundation
import Capacitor
#if canImport(FoundationModels)
import FoundationModels
#endif

@objc(SmartAIPlugin)
public class SmartAIPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "SmartAIPlugin"
    public let jsName = "SmartAI"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "available", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "ask", returnType: CAPPluginReturnPromise)
    ]

    @objc func available(_ call: CAPPluginCall) {
        #if canImport(FoundationModels)
        if #available(iOS 26.0, *) {
            if case .available = SystemLanguageModel.default.availability { call.resolve(["available": true]); return }
        }
        #endif
        call.resolve(["available": false])
    }

    @objc func ask(_ call: CAPPluginCall) {
        let question = call.getString("question") ?? ""
        let context = call.getString("context") ?? ""
        let lang = call.getString("lang") ?? "nl"
        #if canImport(FoundationModels)
        if #available(iOS 26.0, *) {
            guard case .available = SystemLanguageModel.default.availability else { call.reject("unavailable"); return }
            let instructions = """
            You are the SMART buddy. Answer in the language with code \(lang), in short simple sentences.
            Use ONLY the steps and facts in the context below. Never invent amounts, dates, deadlines or button names.
            If the context does not answer the question, say that you do not know and point to the Belastingdienst.
            The user fills in and sends every form themselves.
            Context:
            \(context)
            """
            Task {
                do {
                    let session = LanguageModelSession(instructions: instructions)
                    let response = try await session.respond(to: question)
                    call.resolve(["answer": response.content])
                } catch { call.reject("failed") }
            }
            return
        }
        #endif
        call.reject("unavailable")
    }
}
