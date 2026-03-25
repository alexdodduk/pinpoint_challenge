# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

role = Role.find_or_create_by!(name: "Senior Product Engineer") do |r|
  r.location   = "Remote"
  r.department = "Engineering"
end

[
  "Build full-stack features using Ruby on Rails and React (TypeScript) within a small, focused squad.",
  "Own your product area end-to-end: from understanding real customer workflows and edge cases through to delivery, performance, and ongoing quality.",
  "Contribute to architectural discussions and technical trade-offs, not just implementation.",
  "Help translate product needs and constraints into clean, maintainable solutions.",
  "Review code, mentor others, and raise the technical bar within your squad.",
  "Engage continuously with customer context, building the kind of in-depth product understanding that improves your technical decisions over time.",
  "5+ years of professional software engineering experience building production web applications.",
  "3+ years of production experience with Ruby on Rails.",
  "3+ years building React applications in a production environment.",
  "Comfortable working with TypeScript (our frontend codebase uses it throughout).",
  "Background in startup or scale-up B2B SaaS environments.",
  "Comfortable operating in ambiguity and taking end-to-end ownership.",
  "Experience working on multi-persona, workflow-heavy SaaS products.",
  "Strong written communication — clear, direct, and able to explain technical decisions to non-engineers.",
  "Technically curious with a genuine interest in the problem space, not just the code.",
  "Experience writing automated tests (RSpec, Jest, or similar)."
].each do |description|
  Skill.find_or_create_by!(description: description, role: role)
end
