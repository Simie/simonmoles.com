require "nokogiri"
require "uri"

Dir.chdir("_site") do
  required = %w[index.html about/index.html blog/index.html projects/index.html
                blog/2017/06/05/new-blog-hello-world.html assets/css/main.css feed.xml]
  %w[gravitional nova precision-engineering space-prototype spaced srdebugger typesafe].each do |slug|
    required << "projects/#{slug}/index.html"
  end
  required.each { |path| abort "Missing #{path}" unless File.size?(path) }
  Nokogiri::XML(File.read("feed.xml")) { |config| config.strict.nonet }

  Dir.glob("**/*", File::FNM_DOTMATCH).each do |path|
    next if path == "."
    abort "Unexpected file: #{path}" if File.symlink?(path) || path.match?(%r{(^|/)\.})
    next if File.directory?(path)
    abort "Unexpected file: #{path}" unless path.match?(/\.(html|xml|css|js|jpg|png|gif|svg|webp)$/i)
    next unless path.end_with?(".html")

    html = File.read(path)
    doc = Nokogiri::HTML(html)
    links = doc.css("[href], [src]").map { |node| node["href"] || node["src"] }
    links.concat(html.scan(/url\((\/assets\/[^)]+)\)/).flatten)
    links.each do |link|
      next if link.start_with?("//") || link.match?(/\A[a-z]+:/i)
      target = URI.join("https://simonmoles.com/#{path}", link).path.delete_prefix("/")
      target += "index.html" if target.empty? || target.end_with?("/")
      abort "#{path}: missing #{link}" unless File.file?(target)
    end
  end
end
