import re

with open('app/src/main/java/com/example/data/JaikedRepository.kt', 'r') as f:
    content = f.read()

# Make story 2 unlocked and cost 0
content = re.sub(r'(val story2 = Story\([\s\S]*?)isUnlocked = false', r'\1isUnlocked = true', content)
content = re.sub(r'(val story2 = Story\([\s\S]*?cost =) \d+', r'\1 0', content)

# Make story 3 unlocked and cost 0
content = re.sub(r'(val story3 = Story\([\s\S]*?)isUnlocked = false', r'\1isUnlocked = true', content)
content = re.sub(r'(val story3 = Story\([\s\S]*?cost =) \d+', r'\1 0', content)

with open('app/src/main/java/com/example/data/JaikedRepository.kt', 'w') as f:
    f.write(content)

