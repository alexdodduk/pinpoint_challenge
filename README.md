# Interview Transcript Skill Analyser

A Rails application that helps interviewers and hiring managers identify where specific skills are discussed within a job interview transcript, and whether each mention carries a positive or negative sentiment.

## Purpose

Given a transcript of a job interview and a list of skills being evaluated, this app:

- Highlights the portions of the transcript where each skill is mentioned
- Marks whether each mention reflects the candidate positively or negatively
- Provides a clear, at-a-glance summary of skill coverage across the interview

## Tech Stack

- **Ruby** 3.3.6
- **Rails** 8.0
- **SQLite** (development & test)
- **Tailwind CSS** via `tailwindcss-rails`
- **Hotwire** (Turbo + Stimulus)

## Dependencies

| Gem | Purpose |
|-----|---------|
| `rails` 8.0 | Web framework |
| `sqlite3` | Database (development & test) |
| `tailwindcss-rails` | Utility-first CSS via the Tailwind CLI |
| `turbo-rails` | Hotwire Turbo — fast page navigation & frames |
| `stimulus-rails` | Hotwire Stimulus — lightweight JS controllers |
| `ruby-openai` | OpenAI-compatible client used to call the GitHub Models API for transcript analysis |
| `webmock` *(test)* | Stubs outbound HTTP requests in the test suite |

### GitHub Token (required for transcript analysis)

The LLM analysis feature calls the [GitHub Models API](https://github.com/marketplace/models). You must add a GitHub Personal Access Token (PAT) with the `models:read` scope to the app's encrypted credentials:

```bash
bin/rails credentials:edit
```

Add the following key:

```yaml
github_token: <your-github-pat>
```

The token is read at runtime from `Rails.application.credentials.github_token`. Without it, the "Analyse Transcript" action will return an API authentication error.

## Getting Started

### Prerequisites

- Ruby 3.3.6 (see `.ruby-version`)
- Bundler

### Setup

```bash
bundle install
bin/rails db:create db:migrate
bin/dev
```

### Running Tests

```bash
bin/rails test
```

## Challenge thinking

Hello and thanks for letting me take part in your tech challenge! I had a lot of fun with this project and I surprised myself with how well it worked out!

### Overview

So as you have probably already gathered, I have built a tool that uses AI to conduct sentiment analysis on an interview transcript and lets the interviewer know at-a-glance how well a candidate matches with the skill set the role requires.

### Problem

I saw during the [product demo video](https://youtu.be/4PDgxw04SQk?t=248) that in Pinpoint the interviewer has to manually score a candidate against some skills. What I think could be enhanced here is letting an LLM do some of that work, especially because the interviews are all transcribed, and what better tool to use to compare a list of skills (text) and a transcription (text)? AI of course! Plus this is a huge time-saver, an easy add-on product to your existing offering (think about the new marketplace!), and it's something you can easily tell people about and they will understand both what value is provides, as well as how it is an easy AI win!

Plus, this helps us make better informed decisions, as there might have been parts of the conversation that the interviewer didn't catch when scoring in real time, so this tool will hopefully highlight all of the times the relevant skills were mentioned. This will surely help us make the right hiring decisions!

### Approach

So how it works is once the interview's transcription has been created and sent to you, you can add it to the interview data, and then you can click the "Analyse Transcription" button to watch the magic happen!

Behind the scenes this kicks off a background job, which then creates a prompt that basically includes the list of skills the role requires, the transcript itself, and instructions to the LLM to look for mentions of the skills, and if there are any, analyise the sentiment and let us know if it is negative or positive. The LLM then responds with a JSON object containing all the mentions, the exact exerpt from the transcription, and if they are positive or negative! Then the job creates a list of Mentions related to the interview. Once the job is complete, it broadcasts the list of mentions to a Turbo Stream, which means the Mentions list on the page is updated without any page reload required (welcome to the future of Rails front end development)!

#### Key design decisions

* I intentionally left out any kind of rating system - I do not feel comfortable building a product that could be used to reject a candidate easily based only on LLM-origin data points. I still want a human to be involved in reviewing a transcript, this tool just helps highlight some of the key mentions. There should still be some kinf od disclaimer like "skill highlights are AI generated and should be verified!"
* I wanted to show that we can link the skills of a role to what a candidate says about them simply by using an LLM.
* I intentionally kept the domain small (I ignored interview stages etc) so that the prototype demonstrated the core idea.
* I lifted the main LLM feature to a background job to demonstrate my knowledge of performance decisions, plus it meant I could show off using Turbo to update the page when the background job finishes automatically!
* Once I put production data into the database seeds I saw that the design of the roles list became very busy, so I added a StimulusJS controller to handle showing them all only when a button is clicked.
* I chose to use Simpsons characters as the seed candidates as I love The Simpsons!

### AI Usage

I used Copilot extensively to build this demo. Some fun techniques used are:

* Created and added to [AGENTS.md](./AGENTS.md) to ensure that the code styles were adhered to, that Rails conventions were followed, and that the commits were atomic and tested
* I imported [STYLE.md](./STYLE.md) from [Fizzy's project](https://github.com/basecamp/fizzy) as I did a code review of the project recently in an effort to learn new tecniques from a best-in-class Rails product - and Copilot listened!
* I also told Copilot to read my analysis of Fizzy to use good practises, such as using small controllers, concerns, and REST resources instead of services. You can see this in action in the first refactor commit 598e532
* After that point Copilot started using a different commit message style, which goes to show that you can configure your style guide easily!
* To be honest Copilot pretty much wrote the entire project. Each commit practically represents a prompt, apart from times when I was planning with Copilot how to proceed, such as telling it to use WebMock instead of Minitest::Mock to stop the OpenAI calls in the tests

The **reason** I chose this approach was because I wanted to simply build a prototype which demo'd a new concept, and with the proper guardrails I could get Copilot to do this for me very quickly. For example once I had decided what I wanted to build, and new what I would do in Rails to generate the models/controllers etc, I could just prompt Copilot what to do instead, and it would do it in seconds instead of a few minutes for me to write out each generator script myself. These little speed boosts meant I could submit a much more effective demo than something less functional.

### Tradeoffs and limitations

* If a skill is mentioned more than once, there is currently a bug where only one would be registered. I could fix this by changing the prompt to allow multiple mentions of the same skill, and then update the analysis job to allow for this, but I didn't think it was necessary to show the main idea.
* Sometimes the interviewer is too vague for the LLM to pick up on a skill being mentioned, but it is pretty good. I was expecting for only exact matches to be caught but actually the LLM is pretty good at understanding slightly different language used!
* Some of the UI is a bit sketchy but the core ideas are there
* I decided to just make a Rails application because I believe you don't need anything else to create rich, interactive UIs these days - and hopefully this shows! The downside is I did not demonstrate my TypeScript/React knowledge - but trust me I can work with those too!
* This demo obviously requires access to Copilot, so you can only test this out yourself if you have a Copilot license. However, I did at least add the setup instructions to the README if you did want to try it out! (Copilot has a free trial too....)

### Next Steps

* Right now we only analyse sentiment by "positive" and "negative". This was by design, so that we can show how the technology works. but if we wanted to add a 5-star rating system it should be possible, but would required changing the prompt design.
* Let's put it in front of people who perform the hiring and see if this is something they would like! And get feedback ASAP.

### Setup instructions

See "Setup" above.

### Time spent

I started at 14:30 after our interview because I was so excited! The project structure was up and running in about an hour (basic Rails CRUD app where you can add Roles, Candidates, Interviews, etc, complete with tests). Then I went for a dog walk for an hour, then I came back and started the LLM functionality which took about another 2 hours to perfect and add the background job and Turbo functionality, then another hour cleaning it up and adding the seed data for easy dev env use! So in total around 5 hours, including a dog walk break.

### Final thoughts

This was a really fun project! I am really glad my idea panned out, as otherwise I'm not sure if I would have come up with another fun idea that incorporated AI so well! The Simpsons interviews Copilot came up with as well are hilarious, I literally said out loud "now that is clever" when it created the seed candidates email addresses! I hope you have fun with the project. If you want to try adding your own interviews, use an LLM to generate a transcript by giving a prompt like:

```
Create a transcript of a job interview between Mike (Pinpoint) and Alex (Candidate), which each participant on a new line. The candidate is interviewing for a Senior Product Engineer role. The interview can ask a few questions, one must be about Ruby on Rails experience, which Alex has a lot of, so will respond positively. 
```

Have fun!
