cask "askema" do
  version "1.1.0"
  sha256 "69cdfae4fef8769905219ec305564cdca2ad6143a5fcfe71db4f0e274bc2e235"

  url "https://github.com/LoickMarion/Askema/releases/download/v#{version}/Askema-#{version}-arm64.dmg"
  name "Askema"
  desc "Printable Math Worksheet Generator"
  homepage "https://askemamath.com"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Askema.app"
  service "Make PDF with Askema.workflow"


  # the app is signed ad hoc, not notarized: clear the quarantine flag so the first launch isn't blocked
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Askema.app"]
  end

  zap trash: [
    "~/Library/Application Support/Askema",
    "~/Library/Caches/Askema",
  ]
end