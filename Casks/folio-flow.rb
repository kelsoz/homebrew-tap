cask "folio-flow" do
  version "0.5.1-build.53.6"
  sha256 "392881955db152f2cc4035d5a9f0a16dd80d976ade418a932aa3344bbf1fc7d8"

  url "https://github.com/kelsoz/Folio-Flow/releases/download/v#{version}/Folio-Flow-v#{version}-macOS-Universal.zip"
  name "Folio Flow"
  desc "Fast, minimalist PDF reader and page editor built with Rust"
  homepage "https://github.com/kelsoz/Folio-Flow"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:[.-]build\.\d+(?:\.\d+)*)?)$/i)
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Folio Flow.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-cr", "#{appdir}/Folio Flow.app"],
                   must_succeed: false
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
