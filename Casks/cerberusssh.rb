cask "cerberusssh" do
  version "0.4.0"
  sha256 "c31444c8f5158b6970c4f888c3a972f4c120ffbeac45f514a2d671f50bd8815c"

  url "https://github.com/L4mbd4W0lf/cerberus-ssh/releases/download/v#{version}/CerberusSSH-#{version}.zip"
  name "CerberusSSH"
  desc "Native SSH client with a local-first vault"
  homepage "https://github.com/L4mbd4W0lf/cerberus-ssh"

  depends_on macos: :tahoe

  app "CerberusSSH.app"

  zap trash: [
    "~/Library/Application Support/CerberusSSH",
    "~/Library/Preferences/com.cerberusssh.plist",
    "~/Library/Preferences/com.mythicalsoft.CerberusSSH.plist",
    "~/Library/Saved Application State/com.cerberusssh.savedState",
    "~/Library/Saved Application State/com.mythicalsoft.CerberusSSH.savedState",
  ]

  caveats <<~EOS
    CerberusSSH is not notarised yet, so macOS will refuse to open it.
    After installing (and after each upgrade), clear the quarantine flag once:

      xattr -dr com.apple.quarantine #{appdir}/CerberusSSH.app
  EOS
end
