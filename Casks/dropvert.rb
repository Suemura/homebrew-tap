cask "dropvert" do
  version "0.1.0"
  sha256 "2416243e6f8b05763285d138cd5d84874aeb493c4994e8bfcc794419ae9e8e73"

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
