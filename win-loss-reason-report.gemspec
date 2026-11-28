# frozen_string_literal: true

Gem::Specification.new do |s|
  s.name = 'win-loss-reason-report'
  s.version = '1.0.0'
  s.summary = 'Count why deals were won or lost, with the share and amount per reason'
  s.description = 'Ruby CLI and library: from a CSV of closed deals with an outcome, a reason and an amount, print the win rate and the lost and won reasons ranked by count, share and money. Offline.'
  s.authors = ['OneGTMLab']
  s.email = ['account@onegtmlab.dev']
  s.homepage = 'https://www.onegtmlab.dev/glossary/sales-playbook'
  s.license = 'MIT'
  s.required_ruby_version = '>= 2.7'
  s.files = Dir['lib/**/*.rb', 'bin/*', 'README.md', 'LICENSE']
  s.bindir = 'bin'
  s.executables = ['win-loss-reason-report']
  s.add_dependency 'csv'
  s.metadata = {
    'homepage_uri' => 'https://www.onegtmlab.dev/glossary/sales-playbook',
    'source_code_uri' => 'https://github.com/jaizendra-netizen/win-loss-reason-report',
    'documentation_uri' => 'https://www.onegtmlab.dev/glossary/sales-playbook'
  }
end
