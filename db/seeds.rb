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

role = Role.find_or_create_by!(name: "Senior Product Manager") do |r|
  r.location   = "Remote"
  r.department = "Product"
end

[
  "Own end-to-end delivery for Marketplace features: discovery, spec, build, ship, and iterate (creating clear specs and acceptance criteria that engineering can move on confidently)",
  "Analyse existing Marketplace features and find opportunities to improve adoption and revenue",
  "Use commercial modelling as the primary evidence in roadmap prioritisation (not gut feel, not a feature wish list)",
  "Build pricing and packaging proposals for new and existing upsell features: understand costs (including LLM call costs and third-party licensing), model revenue potential, and present a credible plan",
  "Evaluate build vs. buy decisions with vendors and partners, scope what we'd need to build ourselves, assess third-party costs, and make a defensible recommendation",
  "Work directly with the CFO to build and evolve the upsell line of Pinpoint's financial model",
  "Own the financial performance of the Marketplace vertical and understand the model behind it, not just report what happened",
  "Conduct customer interviews, validate hypotheses, and synthesise insights into clear product decisions",
  "Present roadmap and commercial decisions to senior leadership",
  "Drive cross-functional alignment across Engineering, Design, CS, and Sales",
  "Direct PM experience in B2B SaaS, owning features end-to-end from discovery through to post-launch iteration",
  "Proven experience building pricing and packaging models for SaaS features: understanding cost inputs (licensing, API calls, infrastructure), revenue potential, and how to structure what you charge",
  "Experience evaluating and negotiating build vs. buy decisions with external vendors or partners",
  "Understanding of upsell and NRR mechanics in B2B SaaS. You know why a number is what it is, not just what the number is",
  "Has launched and grown an upsell or credit-based feature and can walk through both the commercial model and the outcome",
  "Ability to defend roadmap decisions under pressure: structured, evidence-led, able to hold your own in senior leadership discussions",
  "Experience working at a startup or scale-up, ideally sub-500 employees. If your entire career has been at large enterprise companies, this is likely a stretch"
].each do |description|
  Skill.find_or_create_by!(description: description, role: role)
end

role = Role.find_or_create_by!(name: "Customer Success Manager") do |r|
  r.location   = "United States"
  r.department = "Customer Success"
end

[
  "Own renewals and expansion end-to-end across your portfolio, with full accountability for Net Revenue Retention",
  "Drive retention by proactively identifying risk, influencing adoption, and leading renewal strategy",
  "Confidently lead upsell and expansion conversations, shaping opportunities, building business cases, and closing incremental revenue",
  "Build strong multi-stakeholder relationships across accounts, ensuring high customer sentiment, advocacy, and long-term value",
  "Support customers through complex technical challenges, including managing escalations and staying close to day-to-day product issues in partnership with Support and Product",
  "Use on-site visits strategically to unblock risk, deepen relationships, and secure renewals or expansion when it counts",
  "Partner with customers to define success metrics and create tailored success plans aligned to their business goals",
  "Act as the voice of the customer internally, feeding insights into Product, Engineering, Sales, and Support",
  "Track and analyze customer health signals, spotting usage, maturity, and growth-based expansion opportunities and turning insight into action",
  "Balance strategic planning with day-to-day problem solving, staying close to customer reality",
  "3+ years in Customer Success within B2B SaaS, with a proven track record of renewals, upsell, and expansion",
  "Experience in an early-stage or high-growth SaaS environment strongly preferred",
  "Experience managing a meaningful commercial portfolio (ideally ~$1M+ ARR, 30–80+ accounts)",
  "Comfortable owning revenue outcomes as a CSM and being measured on NRR",
  "Experience supporting configurable or platform-style B2B SaaS products, rather than simple point solutions",
  "Comfortable working across multiple customer personas, from day-to-day operators to senior decision-makers",
  "Commercially sharp, able to build business cases and influence stakeholders with credibility",
  "High-ownership mindset — you run your portfolio like a business",
  "Calm under pressure and effective at managing proactive lifecycle engagement alongside reactive problem-solving when things go wrong",
  "Data-driven, able to spot trends and turn insight into action",
  "Background in HR tech, recruiting tech, or hands-on recruiting experience is a strong plus",
  "Based in the US (EST or CST), with work authorization and willingness to travel up to 10%"
].each do |description|
  Skill.find_or_create_by!(description: description, role: role)
end

[
  { name: "Homer Simpson",    email: "homer@springfieldpower.com" },
  { name: "Bart Simpson",     email: "bart@springfield-elementary.edu" },
  { name: "Ned Flanders",     email: "ned@leftorium.com" },
  { name: "Montgomery Burns", email: "mrburns@springfieldpower.com" },
  { name: "Marge Simpson",    email: "marge@simpsons.com" },
  { name: "Lisa Simpson",     email: "lisa@springfield-elementary.edu" },
  { name: "Patty Bouvier",    email: "patty@dmv.springfield.gov" },
  { name: "Edna Krabappel",   email: "ekrabappel@springfield-elementary.edu" }
].each do |attrs|
  Candidate.find_or_create_by!(email: attrs[:email]) do |c|
    c.name = attrs[:name]
  end
end
