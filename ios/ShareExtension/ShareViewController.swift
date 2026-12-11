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

    let providers = items.compactMap { $0.attachments }.flatMap { $0 }
    if let urlProvider = providers.first(where: {
      $0.hasItemConformingToTypeIdentifier(UTType.url.identifier)
    }) {
      urlProvider.loadItem(forTypeIdentifier: UTType.url.identifier, options: nil) {
        [weak self] item, _ in
        DispatchQueue.main.async {
          if let url = item as? URL {
            self?.saveAndRedirect(path: url.absoluteString, type: "url")
          } else if let text = item as? String, !text.isEmpty {
            self?.saveAndRedirect(path: text, type: "text")
          } else {
            self?.loadFallbackText(from: providers)
          }
        }
      }
      return
    }

    loadFallbackText(from: providers)
  }

  private func loadFallbackText(from providers: [NSItemProvider]) {
    let textType = UTType.text.identifier
    let plainTextType = UTType.plainText.identifier

    if let textProvider = providers.first(where: {
      $0.hasItemConformingToTypeIdentifier(plainTextType)
        || $0.hasItemConformingToTypeIdentifier(textType)
    }) {
      let typeId = textProvider.hasItemConformingToTypeIdentifier(plainTextType)
        ? plainTextType
        : textType
      textProvider.loadItem(forTypeIdentifier: typeId, options: nil) {
        [weak self] item, _ in
        DispatchQueue.main.async {
          if let text = item as? String, !text.isEmpty {
            self?.saveAndRedirect(path: text, type: "text")
          } else if let attributed = item as? NSAttributedString,
            !attributed.string.isEmpty
          {
            self?.saveAndRedirect(path: attributed.string, type: "text")
          } else {
            self?.finishExtension()
          }
        }
      }
      return
    }

    finishExtension()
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
          application.open(url, options: [:], completionHandler: nil)
          break
        }
        responder = current.next
      }
    } else {
      let selector = sel_registerName("openURL:")
      while let current = responder {
        if current.responds(to: selector) {
          _ = current.perform(selector, with: url)
          break
        }
        responder = current.next
      }
    }

    finishExtension()
  }

  private func finishExtension() {
    extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
  }
}
