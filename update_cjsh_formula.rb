#!/usr/bin/env ruby

# Points cjsh.rb to the archives of the latest stable cjsh release.
require "json"
require "open-uri"

path = File.expand_path("cjsh.rb", __dir__)
release = JSON.parse(URI.open("https://api.github.com/repos/cjshell/cjsh/releases/latest").read)
tag = release.fetch("tag_name")
digests = release.fetch("assets").to_h { |asset| [asset.fetch("name"), asset.fetch("digest")] }

formula = File.read(path)
updated = formula.gsub(/^  version ".*"$/, %Q(  version "#{tag.delete_prefix("v")}"))
updated.gsub!(%r{download/[^"]+/cjsh-v[\d.]+-([\w-]+\.tar\.gz)"(.*?sha256 ")\h{64}}m) do
  name = "cjsh-#{tag}-#{Regexp.last_match(1)}"
  rest = Regexp.last_match(2)
  digest = digests.fetch(name).delete_prefix("sha256:")
  "download/#{tag}/#{name}\"#{rest}#{digest}"
end
abort "Expected 3 archives of #{tag} in cjsh.rb" if updated.scan("download/#{tag}/cjsh-#{tag}-").length != 3

File.write(path, updated)
puts updated == formula ? "cjsh.rb already uses #{tag}" : "Updated cjsh.rb to #{tag}"
