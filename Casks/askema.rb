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

  # the app is signed ad hoc, not notarized: clear the quarantine flag so the first launch isn't blocked
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Askema.app"]

    # the Finder Quick Action: a real copy (not the symlink the `service` stanza makes, which macOS can ignore), also unquarantined
    services = "#{Dir.home}/Library/Services"
    workflow = "#{services}/Make PDF with Askema.workflow"
    system_command "/bin/mkdir", args: ["-p", services]
    system_command "/usr/bin/ditto", args: ["#{staged_path}/Make PDF with Askema.workflow", workflow]
    system_command "/usr/bin/xattr", args: ["-cr", workflow]
    system_command "/System/Library/CoreServices/pbs", args: ["-flush"]
  end

  uninstall delete: "~/Library/Services/Make PDF with Askema.workflow"

  zap trash: [
    "~/Library/Application Support/Askema",
    "~/Library/Caches/Askema",
  ]
end