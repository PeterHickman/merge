# frozen_string_literal: true

require 'English'
require 'fileutils'

def make_dirs(*dirs)
  dirs.each do |dir|
    FileUtils.mkdir_p(dir)
  end
end

def make_file(path, content)
  d = File.dirname(path)
  FileUtils.mkdir_p(d)

  f = File.open(path, 'w')
  f.puts content
  f.close
end

def exec(cmd)
  system("#{cmd} > /dev/null")
  $CHILD_STATUS.to_s.split(/\s+/).last.to_i
end

def check_file(path, content)
  expect(File.exist?(path)).to eq(true), "The file #{path} should exist"

  return unless File.exist?(path)

  c = File.read(path).chomp
  expect(c).to eq(content), "File #{path} should contain [#{content}] but has [#{c}]"
end

def check_dir(path)
  expect(File.exist?(path)).to eq(true), "The directory #{path} should exist"
end

def check_not_dir(path)
  expect(File.exist?(path)).to eq(false), "The directory #{path} should not exist"
end

def check_not_file(path)
  expect(File.exist?(path)).to eq(false), "The file #{path} should not exist"
end
