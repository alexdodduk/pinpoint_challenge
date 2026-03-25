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

# ── Interviews & Transcripts ──────────────────────────────────────────────────

spe_role = Role.find_by!(name: "Senior Product Engineer")
spm_role = Role.find_by!(name: "Senior Product Manager")
csm_role = Role.find_by!(name: "Customer Success Manager")

homer   = Candidate.find_by!(email: "homer@springfieldpower.com")
lisa    = Candidate.find_by!(email: "lisa@springfield-elementary.edu")
burns   = Candidate.find_by!(email: "mrburns@springfieldpower.com")
bart    = Candidate.find_by!(email: "bart@springfield-elementary.edu")

# 1. Homer Simpson — Senior Product Engineer
interview = Interview.find_or_create_by!(role: spe_role, candidate: homer) do |i|
  i.date = Date.new(2026, 2, 10)
end
Transcript.find_or_create_by!(interview: interview) do |t|
  t.body = <<~TRANSCRIPT
    Mike (Pinpoint): Hi Homer, thanks for coming in today. Can you tell us a bit about your engineering background?
    Homer (Candidate): Well, I've been at the Springfield Nuclear Power Plant for about fifteen years now. I basically own the entire safety monitoring console — if something goes wrong, I'm the one who has to fix it. End-to-end, as you tech guys say. Discovery, build, ship, oh yeah.
    Mike (Pinpoint): Great. And what does your day-to-day look like in terms of the tech stack?
    Homer (Candidate): Tech stack... is that like a stack of pancakes? Ha! No, I'm kidding. Mostly I work with the big red button and some blinking lights. I have heard of Ruby — is that a gem? Like a jewel? I haven't used Rails though. Or React. Are those like, train things?
    Mike (Pinpoint): They're web frameworks. Have you done any web application development?
    Homer (Candidate): Mmm... web. I once got really tangled in a web. Does that count? But seriously, no — most of my work is hardware. I did write a macro in Excel once that saved three minutes a day. I was very proud of that.
    Mike (Pinpoint): How do you approach working with a team — code reviews, mentoring, that sort of thing?
    Homer (Candidate): Oh I am great with teams. I once mentored Lenny and Carl through a safety drill. And I always tell the new guys: if the core temperature goes above 4000, just go home. That's mentoring. I do think I raise the bar. The bar at Moe's specifically, but still.
    Mike (Pinpoint): What about written communication — explaining decisions to non-engineers?
    Homer (Candidate): D'oh. I mean, yes. I left a very detailed note for Mr Burns once. It said "the nuclear thing is broken." He said it lacked detail but I thought it was very clear.
    Mike (Pinpoint): And automated testing — do you write tests for your work?
    Homer (Candidate): Tests? Like pop quizzes? I failed a lot of those. I'm more of a "ship it and see what explodes" kind of guy. Usually nothing too bad explodes. Usually.
    Mike (Pinpoint): Finally, are you comfortable operating in ambiguity and taking ownership of problems end-to-end?
    Homer (Candidate): Absolutely. Nobody tells me what to do — mostly because nobody is watching. I own my work completely. When the plant nearly melted down in '97, I handled that entirely on my own. Solved it with a crayon, actually. Very end-to-end.
  TRANSCRIPT
end

# 2. Lisa Simpson — Senior Product Manager
interview = Interview.find_or_create_by!(role: spm_role, candidate: lisa) do |i|
  i.date = Date.new(2026, 2, 14)
end
Transcript.find_or_create_by!(interview: interview) do |t|
  t.body = <<~TRANSCRIPT
    Mike (Pinpoint): Hi Lisa, great to meet you. Can you walk us through how you approach roadmap prioritisation?
    Lisa (Candidate): Absolutely. I'm a firm believer that gut feel is not a strategy. Every item on my roadmap has to be backed by a commercial model — I build a revenue impact estimate and a cost model before anything gets prioritised. I've done this even at Springfield Elementary's student council, where I modelled the impact of a new vending machine policy on lunch revenue. The principal was impressed, if a little confused.
    Mike (Pinpoint): That's a great answer. Have you worked directly with finance stakeholders on product decisions?
    Lisa (Candidate): Yes, I actually built a full financial model for our lemonade stand expansion last summer in partnership with my dad's accountant — well, I built it and he signed it. We modelled margin per unit, pricing tiers, and regional demand. I'd love to work directly with a CFO to evolve a product's upsell line. That kind of work is where I feel most energised.
    Mike (Pinpoint): Tell me about a time you evaluated a build vs. buy decision.
    Lisa (Candidate): We needed a new grading software tool at school. I evaluated three vendors, modelled out their licensing costs against what it would take to build something ourselves, and presented a recommendation to the school board. I recommended buying, with a caveat about one vendor's data privacy terms that I flagged to the board. They overruled me, which I thought was a mistake, but I presented the case clearly and with evidence.
    Mike (Pinpoint): How do you handle customer research — do you talk to customers directly?
    Lisa (Candidate): Always. I think there's no substitute for sitting with someone and watching them struggle with your product. I've done structured interviews, contextual enquiry, and survey analysis. I synthesise findings into a clear insight document and use it to directly inform decisions. I never present a recommendation without grounding it in customer evidence.
    Mike (Pinpoint): What about cross-functional alignment — working with engineering, design, sales?
    Lisa (Candidate): I think of myself as a connector. I've run weekly cross-functional standups, maintained shared decision logs, and made sure nobody is surprised by a roadmap change. The biggest failure I've seen is when product and engineering get misaligned mid-sprint — I work hard to prevent that with clear specs upfront.
    Mike (Pinpoint): One concern we have is that this role requires experience in a startup or scale-up environment. Your background seems fairly... academic?
    Lisa (Candidate): That's a fair challenge. I haven't worked at a startup per se — unless you count running a jazz band and managing four musicians with competing egos on a budget of zero dollars. But I recognise that's not the same as operating in a fast-moving commercial environment. It's genuinely the area I feel least prepared for, and I want to be honest about that rather than oversell it.
  TRANSCRIPT
end

# 3. Montgomery Burns — Customer Success Manager
interview = Interview.find_or_create_by!(role: csm_role, candidate: burns) do |i|
  i.date = Date.new(2026, 2, 18)
end
Transcript.find_or_create_by!(interview: interview) do |t|
  t.body = <<~TRANSCRIPT
    Mike (Pinpoint): Good morning Mr Burns, thanks for joining us. Can you tell us about your approach to customer relationships?
    Burns (Candidate): Relationships? I prefer to think of customers as revenue units. You maintain them until they depreciate, then you replace them. Strong sentiment is irrelevant — what matters is that they continue to pay. I find that fear is a perfectly adequate substitute for advocacy.
    Mike (Pinpoint): Right... we do a lot of work on customer health and proactive risk identification. How do you approach that?
    Burns (Candidate): Risk identification is simple: if they stop paying, they were a risk. I see no value in proactive intervention. In my experience, customers who complain are simply looking for an excuse not to pay. I recommend ignoring them until the invoice is overdue, then deploying legal.
    Mike (Pinpoint): We'd expect you to act as the voice of the customer internally, feeding insights back to Product and Engineering. Is that something you've done?
    Burns (Candidate): Frankly, I find customer opinions to be an obstacle to efficiency. I did once relay a customer complaint to my engineering team. They fixed it. The customer complained about something else. I concluded that listening to customers creates more complaints, and I have not repeated the experiment.
    Mike (Pinpoint): How do you manage a commercial portfolio and track NRR?
    Burns (Candidate): Now this I am good at. I have personally overseen a portfolio worth several hundred million dollars. I track every account with ruthless precision. Net Revenue Retention, expansion, upsell — I understand these metrics intimately and I am deeply motivated by them. Numbers are where I excel. It is the human element I find... tiresome.
    Mike (Pinpoint): What about on-site visits and travel to customers?
    Burns (Candidate): I do not travel to customers. Customers travel to me. I have a very comfortable chair and I see no reason to leave it. If a customer requires a visit to feel valued, I question whether they are the right kind of customer.
    Mike (Pinpoint): Are you comfortable working with multiple customer personas — operators, senior decision-makers?
    Burns (Candidate): I only speak to decision-makers. Operators are, by definition, not worth my time. I have excellent relationships with CEOs, CFOs, and the occasional foreign dignitary. Anyone below director level is welcome to speak to Smithers.
    Mike (Pinpoint): Finally, how do you stay data-driven and spot trends across your portfolio?
    Burns (Candidate): I have a team for that. They bring me a report every Monday. I glance at it. If the numbers are up, I reward myself with a light lunch. If they are down, I release the hounds. It has worked for sixty years and I see no reason to change.
  TRANSCRIPT
end

# 4. Bart Simpson — Senior Product Engineer
interview = Interview.find_or_create_by!(role: spe_role, candidate: bart) do |i|
  i.date = Date.new(2026, 3, 3)
end
Transcript.find_or_create_by!(interview: interview) do |t|
  t.body = <<~TRANSCRIPT
    Mike (Pinpoint): Hi Bart, thanks for coming in. Tell me a bit about your engineering experience.
    Bart (Candidate): Yeah sure. I've built loads of stuff. Mostly pranks, but some of them were pretty technical. I once built an automated prank-call system using a Raspberry Pi and some Python I taught myself. It worked great until Moe changed his number.
    Mike (Pinpoint): Have you worked with Ruby on Rails or React?
    Bart (Candidate): Nah. I've heard of Ruby — isn't that like a Pokemon? And React sounds like something my sister does when I eat her homework. I mostly do Python and a bit of JavaScript when I feel like it. Rails sounds boring anyway.
    Mike (Pinpoint): What about TypeScript?
    Bart (Candidate): Don't have a type. I wing it.
    Mike (Pinpoint): How do you approach building things end-to-end — from idea through to shipping?
    Bart (Candidate): Oh that I'm actually pretty good at. When I decided to start my own unlicensed radio station, I did everything myself — found the frequency, built the transmitter, wrote the content, launched it, dealt with the FCC shutdown, and iterated into a podcast. Full ownership, start to finish. Nobody helped me and I didn't want them to.
    Mike (Pinpoint): What about working with a team — code reviews, mentoring?
    Bart (Candidate): I don't really do reviews. I did once look at Milhouse's code and told him it was bad. He cried. Does that count? I'm more of a lone wolf. Teams slow me down.
    Mike (Pinpoint): How do you handle written communication with non-technical stakeholders?
    Bart (Candidate): I wrote a very persuasive letter to the school board once arguing that homework was unconstitutional. It had citations and everything. So I can do it when I care. When I don't care, my communication is... minimal.
    Mike (Pinpoint): Are you comfortable with ambiguity?
    Bart (Candidate): Dude, I have been grounded, expelled, and sent to military school. I thrive in chaos. Ambiguity is my natural habitat.
    Mike (Pinpoint): Do you write automated tests?
    Bart (Candidate): I test by running it and seeing if it works. If it doesn't, I run it again. If it still doesn't, I blame Milhouse.
  TRANSCRIPT
end
