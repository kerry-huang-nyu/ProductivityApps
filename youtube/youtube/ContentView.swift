//
//  ContentView.swift
//  youtube
//
//  Created by Kerry Huang on 4/2/26.
//

import SwiftUI
import WebKit

struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        // No-op for now
    }
}
struct ContentView: View {
    var body: some View {
        WebView(url: URL(string: "https://youtube.com")!)
            .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
