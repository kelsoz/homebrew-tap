cask "folio-flow" do
  version "0.5.7"
  sha256 "d94d83afcf7351a674e16dfd1aaca062895d6207d68be1895650336b7297121e"

  url "https://github.com/kelsoz/Folio-Flow/releases/download/v#{version}/Folio-Flow-v#{version}-macOS-Universal.zip"
  name "Folio Flow"
  desc "Fast, minimalist PDF reader and page editor built with Rust"
  homepage "https://github.com/kelsoz/Folio-Flow"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:[.-]build\.\d+(?:\.\d+)*)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Folio Flow.app"

  postflight_steps do
    on_macos do
      run "/usr/bin/xattr",
          args:           ["-cr", "{{appdir}}/Folio Flow.app"],
          writable_paths: ["{{appdir}}/Folio Flow.app"],
          must_succeed:   false
    end
  end

  zap trash: [
    "~/Library/Application Support/Folio Flow",
    "~/Library/Preferences/com.kelsoz.folio-flow.plist",
    "~/Library/Saved Application State/com.kelsoz.folio-flow.savedState",
  ]

  caveats <<~EOS
    Folio Flow is ad-hoc signed (not notarized with an Apple Developer ID).
    This cask clears the quarantine attribute automatically after install.
    If macOS Gatekeeper still blocks launch, run:
      xattr -cr "/Applications/Folio Flow.app"
    or allow it in System Settings -> Privacy & Security.
  EOS
end
