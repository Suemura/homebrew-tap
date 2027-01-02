cask "dropvert" do
  version "0.1.1"
  sha256 "e848023ab2eebf3d8a3ce0dfb802c6748d4c3682211b1525b3cee12edcc4155e"

  url "https://github.com/Suemura/dropvert/archive/refs/tags/v#{version}.tar.gz"
  name "Dropvert"
  desc "Drag-and-drop image converter"
  homepage "https://github.com/Suemura/dropvert"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Dropvert.app"

  # 展開したソースをその場でビルドし、成果物を app artifact として渡す。
  # installer script: ではなく preflight_steps + app にしているのは、artifact を
  # 持たない形にすると brew uninstall がアプリを消せなくなるため。
  # GitHub の tarball は先頭に「dropvert-<版>」のフォルダを持ち、Homebrew は
  # それを剥がさない。network_access は build.sh が WebP ツールを取得するため。
  preflight_steps do
    run "dropvert-#{version}/build.sh",
        base:           :staged_path,
        args:           ["{{staged_path}}"],
        network_access: true,
        print_stdout:   true
  end

  zap trash: "~/Library/Preferences/io.github.suemura.dropvert.plist"
end
