cask "shatl" do
  version "1.0.7,9"
  sha256 "fb6876b5281c35159a5eb12cfdc3a9d7eeea896988f55b54fa75f1ea32c3d661"

  language "de" do
    "Shatl ist nicht mit einem Apple Developer ID-Zertifikat signiert. Deshalb kann macOS den ersten Start blockieren. Öffne Shatl im Ordner „Programme“. Schließe die Warnmeldung, falls sie erscheint. Wähle in den „Systemeinstellungen“ unter „Datenschutz & Sicherheit“ die Option „Dennoch öffnen“ und bestätige, dass du Shatl öffnen möchtest."
  end
  language "en", default: true do
    "Shatl isn’t signed with an Apple Developer ID certificate, so macOS may block it the first time you open it. Open Shatl from the Applications folder. If a warning appears, dismiss it, then go to System Settings → Privacy & Security and click Open Anyway. Confirm that you want to open Shatl."
  end
  language "es" do
    "Shatl no está firmado con un certificado Developer ID de Apple, por lo que macOS puede impedir que se abra por primera vez. Abre Shatl desde la carpeta Aplicaciones. Si aparece un aviso, ciérralo, ve a Ajustes del Sistema → Privacidad y seguridad y haz clic en «Abrir igualmente». Luego confirma que quieres abrir Shatl."
  end
  language "fr" do
    "Shatl n’est pas signé avec un certificat Developer ID d’Apple. macOS peut donc bloquer sa première ouverture. Ouvrez Shatl depuis le dossier Applications. Si une alerte s’affiche, fermez-la, puis accédez à Réglages Système → Confidentialité et sécurité et cliquez sur « Ouvrir quand même ». Confirmez ensuite l’ouverture de Shatl."
  end
  language "ja" do
    "ShatlはAppleのDeveloper ID証明書で署名されていないため、macOSが初回の起動をブロックすることがあります。「アプリケーション」フォルダからShatlを開いてください。警告が表示された場合は閉じ、「システム設定」→「プライバシーとセキュリティ」で「このまま開く」をクリックします。その後、Shatlを開くことを確認してください。"
  end
  language "ru" do
    "Shatl не подписан сертификатом Apple Developer ID, поэтому macOS может заблокировать первый запуск. Откройте Shatl из папки «Программы». Если появится предупреждение, закройте его и выберите «Всё равно открыть» в разделе «Системные настройки → Конфиденциальность и безопасность». Затем подтвердите открытие Shatl."
  end
  language "zh-Hans", "zh-CN", "zh-SG" do
    "Shatl 未使用 Apple Developer ID 证书签名，因此 macOS 可能会阻止首次打开。从“应用程序”文件夹打开 Shatl。如果出现警告，请关闭它，然后前往“系统设置”→“隐私与安全性”，点按“仍要打开”。随后确认打开 Shatl。"
  end

  url "https://github.com/mamontov-design/Shatl/releases/download/v#{version.csv.first}-build.#{version.csv.second}/Shatl.dmg"
  name "Shatl"
  desc "BitTorrent client for Apple Silicon Macs"
  homepage "https://mamontov-design.github.io/Shatl/"

  auto_updates true
  depends_on arch: :arm64, macos: :tahoe

  app "Shatl.app"

  caveats language
end
