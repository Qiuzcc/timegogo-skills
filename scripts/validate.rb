require 'yaml'
require 'pathname'
require 'uri'

def metadata(file, errors)
  header = file.read.match(/\A\uFEFF?---[ \t]*\r?\n(.*?)^---[ \t]*\r?$/m)
  data = YAML.safe_load(header[1]) if header
  unless data.is_a?(Hash)
    errors << "#{file}: 缺少有效的 YAML 前置元数据"
    return
  end

  %w[name description].each do |key|
    value = data[key]
    unless value.is_a?(String) && !value.strip.empty?
      errors << "#{file}: #{key} 必须是非空字符串"
    end
  end
  data['name'] if data['name'].is_a?(String)
rescue Psych::Exception => e
  errors << "#{file}: YAML 解析失败，#{e.message}"
  nil
end

# 编写指南中用于演示目录结构的虚构文件。
EXAMPLES = {
  '.agents/skills/writing-skills/SKILL.md' => %w[scripts/tool.sh scripts/tool.js],
  '.agents/skills/writing-skills/references/anthropic-best-practices.md' => %w[scripts/helper.py]
}.freeze

# 只解析仓库使用的单行链接，跳过围栏代码示例。
def local_links(file, errors)
  links = []
  skill = file.to_s[%r{\A\.agents/skills/[^/]+}]
  fence = nil
  file.each_line.with_index(1) do |line, number|
    if fence
      fence = nil if line.match?(fence)
      next
    end
    if (marker = line[/^\s*(`{3,}|~{3,})/, 1])
      fence = /^\s*#{marker[0]}{#{marker.size},}\s*$/
      next
    end

    # 行内资源路径以所属技能为基准，Markdown 链接以当前文件为基准。
    if skill
      line.scan(%r{(?<!\[)`((?:references|scripts|assets)/[\w./-]+\.[\w-]+)`}) do |path,|
        next if EXAMPLES.fetch(file.to_s, []).include?(path)
        errors << "#{file}:#{number}: 找不到 #{skill}/#{path}" unless File.file?(File.join(skill, path))
      end
    end

    text = line.gsub(/`[^`]*`/, '')
    targets = text.scan(/\]\(\s*(?:<([^>]+)>|([^\s)]+))(?:\s+"[^"]*")?\s*\)/).flatten.compact
    definition = text[/^\s*\[[^\]]+\]:\s*<?([^>\s]+)/, 1]
    targets << definition if definition
    targets.each do |url|
      next if url.match?(%r{\A(?:[a-z][\w+.-]*:|//|#|\?)}i)
      path = URI::DEFAULT_PARSER.unescape(url.split(/[?#]/).first)
      target = file.dirname.join(path).cleanpath
      errors << "#{file}:#{number}: 找不到 #{path}" unless target.exist?
      links << target
    end
  end
  links.uniq
end

errors = []
names = {}
skills = Pathname.glob('.agents/skills/*').select(&:directory?).map { |dir| dir/'SKILL.md' }
errors << '.agents/skills 下未找到技能目录' if skills.empty?
skills.each do |file|
  unless file.file?
    errors << "#{file}: 缺少技能入口文件"
    next
  end
  name = metadata(file, errors)
  next unless name
  errors << "#{file}: name #{name.inspect} 与目录名不一致" unless name == file.dirname.basename.to_s
  errors << "#{file}: name #{name.inspect} 与 #{names[name]} 重复" if names.key?(name)
  names[name] = file
end

readme = Pathname('README.md')
pages = Pathname.glob('docs/skills/*.md')
files = [readme] + pages + Pathname.glob('.agents/skills/**/*.md')
links = {}
files.each do |file|
  if file.file?
    links[file] = local_links(file, errors)
  else
    errors << "#{file}: 文件不存在"
  end
end

# 首页按技能包导航，详情页负责列出所有技能。
(pages - links.fetch(readme, [])).each { |page| errors << "README.md: 未收录 #{page}" }
indexed = pages.flat_map { |page| links.fetch(page, []) }
(skills - indexed).each { |file| errors << "docs/skills: 未收录 #{file}" }

errors.each { |error| warn error }
puts "检查了 #{skills.size} 个技能和 #{pages.size} 个索引页，发现 #{errors.size} 个问题。"
exit(errors.empty? ? 0 : 1)
