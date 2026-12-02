import re

with open('generate_stories.py', 'r') as f:
    content = f.read()

# Replace the formatting string in the generation loop to include imageUrl
old_str = "Story(id = {d[0]}, title = \"{d[1]}\", description = \"{d[2]}\", content = \"{d[3]}\", isUnlocked = false, cost = 20)"

new_str = "Story(id = {d[0]}, title = \"{d[1]}\", description = \"{d[2]}\", content = \"{d[3]}\", isUnlocked = false, cost = 20, imageUrl = \"https://image.pollinations.ai/prompt/folklore%20mythology%20\" + d[1].replace(' ', '%20') + \"%20filipino%20watercolor%20illustration?width=800&height=1200&nologo=true\")"

content = content.replace(old_str, new_str)

with open('generate_stories.py', 'w') as f:
    f.write(content)

