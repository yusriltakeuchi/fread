import UIKit
import UniformTypeIdentifiers

/// Lightweight iOS Share Extension that extracts a shared web URL or text,
/// stores it in the shared App Group container using the wire schema expected
/// by `receive_sharing_intent`, and immediately hands off to the host app.
@objc(ShareViewController)
final class ShareViewController: UIViewController {
  private static let schemePrefix = "ShareMedia"
  private static let userDefaultsKey = "ShareKey"
  private static let userDefaultsMessageKey = "ShareMessageKey"
  private static let appGroupIdKey = "AppGroupId"

  private struct SharedMediaPayload: Encodable {
    let path: String
    let type: String
  }

  private var didProcessShare = false
  private var didFinish = false

  override func viewWillAppear(_ animated: Bool) {
    super.viewWillAppear(animated)
    view.backgroundColor = .clear
    var ancestor = view.superview
    while let current = ancestor {
      current.backgroundColor = .clear
      current.isOpaque = false
      ancestor = current.superview
    }
  }

  override func viewDidAppear(_ animated: Bool) {
    super.viewDidAppear(animated)
    guard !didProcessShare else { return }
    didProcessShare = true
    processIncomingShare()
  }

  private func processIncomingShare() {
    guard
      let items = extensionContext?.inputItems as? [NSExtensionItem],
      !items.isEmpty
    else {
      finishExtension()
      return
    }

    let urlType = UTType.url.identifier
    let fileUrlType = UTType.fileURL.identifier
    let plainTextType = UTType.plainText.identifier
    let textType = UTType.text.identifier

    var webUrls: [String] = []
    var texts: [String] = []

    for item in items {
      if let contentText = item.attributedContentText?.string.trimmingCharacters(
        in: .whitespacesAndNewlines
      ), !contentText.isEmpty {
        texts.append(contentText)
      }
    }

    let providers = items.compactMap { $0.attachments }.flatMap { $0 }
    let group = DispatchGroup()

    for provider in providers {
      if provider.hasItemConformingToTypeIdentifier(urlType),
        !provider.hasItemConformingToTypeIdentifier(fileUrlType)
      {
        group.enter()
        provider.loadItem(forTypeIdentifier: urlType, options: nil) { item, _ in
          let extractedUrl = Self.extractWebUrl(from: item)
          let fallbackText = Self.extractText(from: item)
          DispatchQueue.main.async {
            if let extractedUrl {
              webUrls.append(extractedUrl)
            } else if let fallbackText {
              texts.append(fallbackText)
            }
            group.leave()
          }
        }
      }

      if provider.hasItemConformingToTypeIdentifier(plainTextType)
        || provider.hasItemConformingToTypeIdentifier(textType)
      {
        let resolvedTextType = provider.hasItemConformingToTypeIdentifier(plainTextType)
          ? plainTextType
          : textType
        group.enter()
        provider.loadItem(forTypeIdentifier: resolvedTextType, options: nil) { item, _ in
          let extractedText = Self.extractText(from: item)
          DispatchQueue.main.async {
            if let extractedText {
              texts.append(extractedText)
            }
            group.leave()
          }
        }
      }
    }

    group.notify(queue: .main) { [weak self] in
      guard let self else { return }
      if let selectedUrl = Self.selectPreferredUrl(from: webUrls) {
        self.saveAndRedirect(path: selectedUrl, type: "url")
        return
      }
      if let selectedText = Self.selectPreferredText(from: texts) {
        self.saveAndRedirect(path: selectedText, type: "text")
        return
      }
      self.finishExtension()
    }
  }

  private static func extractWebUrl(from item: NSSecureCoding?) -> String? {
    if let url = item as? URL {
      return isHttpUrl(url) ? url.absoluteString : nil
    }
    if let text = extractText(from: item),
      let url = URL(string: text),
      isHttpUrl(url)
    {
      return url.absoluteString
    }
    return nil
  }

  private static func extractText(from item: NSSecureCoding?) -> String? {
    if let text = item as? String {
      let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
      return trimmed.isEmpty ? nil : trimmed
    }
    if let attributed = item as? NSAttributedString {
      let trimmed = attributed.string.trimmingCharacters(in: .whitespacesAndNewlines)
      return trimmed.isEmpty ? nil : trimmed
    }
    if let data = item as? Data,
      let text = String(data: data, encoding: .utf8)
    {
      let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
      return trimmed.isEmpty ? nil : trimmed
    }
    return nil
  }

  private static func isHttpUrl(_ url: URL) -> Bool {
    guard let scheme = url.scheme?.lowercased() else { return false }
    return scheme == "http" || scheme == "https"
  }

  private static func selectPreferredUrl(from urls: [String]) -> String? {
    if let preferred = urls.first(where: { candidate in
      guard let host = URL(string: candidate)?.host?.lowercased() else { return false }
      return host == "medium.com"
        || host.hasSuffix(".medium.com")
        || host.contains("freedium")
    }) {
      return preferred
    }
    return urls.first
  }

  private static func selectPreferredText(from texts: [String]) -> String? {
    if let withUrl = texts.first(where: { candidate in
      let lowered = candidate.lowercased()
      return lowered.contains("https://") || lowered.contains("http://")
    }) {
      return withUrl
    }
    return texts.first
  }

  private func resolveIds() -> (hostBundleId: String, appGroupId: String) {
    let extensionBundleId = Bundle.main.bundleIdentifier ?? ""
    let hostBundleId: String
    if let lastDot = extensionBundleId.lastIndex(of: ".") {
      hostBundleId = String(extensionBundleId[..<lastDot])
    } else {
      hostBundleId = extensionBundleId
    }

    let configuredGroup = Bundle.main.object(forInfoDictionaryKey: Self.appGroupIdKey) as? String
    let appGroupId = (configuredGroup?.isEmpty == false)
      ? configuredGroup!
      : "group.\(hostBundleId)"
    return (hostBundleId, appGroupId)
  }

  private func saveAndRedirect(path: String, type: String) {
    let (hostBundleId, appGroupId) = resolveIds()
    let payload = [SharedMediaPayload(path: path, type: type)]
    if let encoded = try? JSONEncoder().encode(payload),
      let defaults = UserDefaults(suiteName: appGroupId)
    {
      defaults.set(encoded, forKey: Self.userDefaultsKey)
      defaults.removeObject(forKey: Self.userDefaultsMessageKey)
      defaults.synchronize()
    }

    guard let redirectUrl = URL(string: "\(Self.schemePrefix)-\(hostBundleId):share") else {
      finishExtension()
      return
    }
    openHostApp(redirectUrl)
  }

  private func openHostApp(_ url: URL) {
    var responder: UIResponder? = self
    if #available(iOS 18.0, *) {
      while let current = responder {
        if let application = current as? UIApplication {
          application.open(url, options: [:]) { [weak self] _ in
            self?.finishExtension()
          }
          return
        }
        responder = current.next
      }
      finishExtension()
    } else {
      let selector = sel_registerName("openURL:")
      while let current = responder {
        if current.responds(to: selector) {
          _ = current.perform(selector, with: url)
          break
        }
        responder = current.next
      }
      finishExtension()
    }
  }

  private func finishExtension() {
    guard !didFinish else { return }
    didFinish = true
    extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
  }
}
