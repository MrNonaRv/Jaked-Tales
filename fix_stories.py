import json

data = [
    (5, "Ang Alamat ng Makahiya", "The Legend of the Sensitive Plant.", "A very shy and kind girl named Maria is hidden in the garden by her mother to protect her from bandits. When the mother returns, Maria is gone, replaced by a tiny, shy plant that folds its leaves when touched.", "What happened to Maria?", "She turned into a shy plant", "She ran away", "She defeated the bandits", "She fell asleep", "A", "What is the moral of the story?", "A mother's protective love and shyness", "To always fight back", "To never hide in gardens", "Plants are magical", "A"),
    (6, "Ang Alamat ng Saging", "The Legend of the Banana.", "A beautiful girl falls in love with a magical, enchanted being. When he is forced to leave the human world, he leaves his hands behind, which are buried and grow into the first banana plant (whose fruit resembles fingers).", "What did the enchanted being leave behind?", "His heart", "His hands", "A ring", "A necklace", "B", "What is the main theme?", "Everlasting love and sacrifice", "Magic is dangerous", "Do not talk to strangers", "Farming is hard", "A"),
    (7, "Ang Alamat ng Sampaguita", "The Legend of the Sampaguita.", "Two lovers from rival barangays are separated by a bitter tribal war. Their dying vow to each other, 'Sumpa kita' (I promise you), gives birth to a fragrant white flower on their graves.", "What does 'Sumpa kita' mean?", "I love you", "I promise you", "Goodbye", "Forever", "B", "What is the moral of the story?", "Tribal wars are good", "Keeping promises and loyalty", "Flowers are fragrant", "Never fall in love", "B"),
    (8, "Ang Alamat ng Kasoy", "The Legend of the Cashew.", "A seed sitting inside a fruit wishes to see the outside world and hear the birds sing. A fairy grants the wish by putting the seed on the outside. When a terrible storm comes, the seed is cold and scared, but the magic cannot be undone.", "Why is the cashew seed outside the fruit?", "It was cursed", "It wished to see the outside world", "It fell out", "A bird moved it", "B", "What is the moral?", "Be careful what you wish for", "Fairies are evil", "Seeds need rain", "Storms are scary", "A"),
    (9, "Ang Alamat ng Gagamba", "The Legend of the Spider.", "An arrogant young weaver named Amba boasts that her skills are far superior to anyone else's, even the gods. For her disrespect and pride, she is transformed into a spider, cursed to weave webs forever.", "What was Amba transformed into?", "A bird", "A spider", "A snake", "A worm", "B", "What is the moral lesson?", "Weaving is a bad skill", "Humility and avoiding arrogance", "Spiders are great weavers", "Never talk to gods", "B"),
    (10, "Ang Alamat ng Araw at Buwan", "The Legend of the Sun and Moon.", "The sun and moon were married, but a bitter quarrel over who should watch their star-children led to the sun chasing the moon across the sky forever, creating the cycle of day and night.", "Why does the sun chase the moon?", "They are playing a game", "Because of a bitter quarrel", "To share the sky", "To wake the stars", "B", "What does this legend teach us?", "Understanding and managing anger", "Stars are children", "The sun is faster", "Never get married", "A"),
    (11, "Bakit Mataas ang Langit", "Why the Sky is High.", "In the ancient days, the sky was so low that people could touch it. People pounding rice with tall wooden pestles kept hitting the sky out of carelessness, forcing the sky to rise higher and higher to avoid being hit.", "Why did the sky rise higher?", "To make room for clouds", "Because people kept hitting it with pestles", "To touch the stars", "Because of a storm", "B", "What is the moral?", "Rice is hard to pound", "Respecting nature and mindfulness", "Pestles are dangerous", "The sky is fragile", "B"),
    (12, "Ang Alamat ng Paru-paro", "The Legend of the Butterfly.", "Two sisters live together—one is kind and hardworking, while the other is cruel and vain. The cruel sister is punished by a fairy and turned into a hairy caterpillar, eventually transforming into a beautiful butterfly to learn grace and gentleness.", "What was the cruel sister turned into initially?", "A butterfly", "A caterpillar", "A flower", "A bird", "B", "What is the lesson of this story?", "Inner beauty is more important than outer beauty", "Sisters always fight", "Fairies like butterflies", "Caterpillars are ugly", "A"),
    (13, "Ang Alamat ng Palay", "The Legend of Rice.", "Early humans had to constantly hunt for food to survive. The gods took pity on their exhaustion and gave them the first grains of rice, teaching them the value of farming and patience.", "What did the gods give to the humans?", "Meat", "Rice grains", "Water", "Tools", "B", "What does this legend teach?", "Hunting is better", "The value of hard work and agriculture", "Gods like rice", "Patience is a waste of time", "B"),
    (14, "Ang Inahing Manok at ang Lawin", "The Hen and the Hawk.", "A hen borrows a beautiful ring from a hawk to wear to a party, but she carelessly loses it in the dirt. The hawk promises to hunt her chicks until she finds it, which is why chickens constantly scratch the ground today.", "What did the hen lose?", "A necklace", "A ring", "A bracelet", "A crown", "B", "What is the moral of the story?", "Never go to parties", "Responsibility and taking care of borrowed things", "Hawks are mean", "Rings belong in the dirt", "B"),
    (15, "Si Pilandok at ang Batingaw", "Pilandok and the Bell.", "A clever but mischievous trickster named Pilandok fools a greedy king into hitting a giant sleeping python, claiming it is a magical bell belonging to his ancestors.", "What did Pilandok claim the python was?", "A treasure", "A magical bell", "A crown", "A shield", "B", "What is the lesson here?", "Wit can overcome brute force and greed", "Pythons are good bells", "Kings are always smart", "Never trust a bell", "A"),
    (16, "Ang Aso at ang Kanyang Anino", "The Dog and His Shadow.", "A dog carrying a delicious piece of meat crosses a bridge and sees his reflection in the water. Thinking it's another dog with a bigger piece of meat, he barks to steal it, dropping his own meat into the river.", "What did the dog see in the water?", "A fish", "His own reflection", "Another dog", "A bone", "B", "What is the moral?", "Greed leads to losing what you have", "Bridges are dangerous", "Dogs like water", "Meat is heavy", "A"),
    (17, "Ang Uwak na Nagpanggap", "The Pretending Crow.", "A crow finds some discarded peacock feathers and sticks them onto his body to look beautiful so he can join the peacocks. He is rejected by the peacocks for being an imposter, and rejected by his fellow crows for abandoning them.", "What feathers did the crow use?", "Eagle feathers", "Peacock feathers", "Parrot feathers", "Swan feathers", "B", "What is the moral of the story?", "Peacocks are friendly", "Be true to yourself and don't pretend", "Crows are ugly", "Feathers are fashionable", "B"),
    (18, "Si Juan Tamad at ang Bayabas", "Juan Tamad and the Guava.", "A famously lazy boy named Juan lies directly under a guava tree with his mouth wide open, waiting for the fruit to fall in rather than exerting the effort to climb the tree and pick it.", "What was Juan waiting for under the tree?", "Rain", "A guava to fall in his mouth", "A bird", "A leaf", "B", "What does this story teach?", "Guavas are heavy", "The foolishness of extreme laziness", "Waiting is good", "Trees are tall", "B"),
    (19, "Ang Leon at ang Daga", "The Lion and the Mouse.", "A mighty lion catches a tiny mouse but decides to let it go. Later, the lion is trapped in a hunter's net, and the tiny mouse repays the favor by gnawing through the ropes to set the lion free.", "How did the mouse help the lion?", "By roaring loud", "By gnawing through the ropes", "By fetching water", "By scaring the hunter", "B", "What is the moral?", "Mice are scary", "Kindness is never wasted", "Lions are weak", "Nets are easy to break", "B"),
    (20, "Ang Palaka at ang Baka", "The Frog and the Cow.", "A vain little frog sees a massive cow and tries to inflate himself by holding his breath to become just as big. He ignores the warnings of his friends, puffs up too much, and bursts.", "Why did the frog puff up?", "To scare a predator", "To become as big as a cow", "To swim faster", "To sing louder", "B", "What is the lesson?", "Cows are small", "The dangers of vanity and false pride", "Frogs can fly", "Holding breath is safe", "B"),
    (21, "Ang Kabayo at ang Kalabaw", "The Horse and the Carabao.", "A fast, sleek horse mocks a slow, plodding carabao (water buffalo). However, when a heavy load needs pulling through a deep, muddy field, the steady carabao succeeds effortlessly while the fast horse gets stuck.", "Who succeeded in pulling the heavy load?", "The horse", "The carabao", "Both", "Neither", "B", "What is the moral of the story?", "Horses are stronger", "Respecting different abilities and persistence", "Mud is fun", "Carabaos are fast", "B")
]

out_file = "app/src/main/java/com/example/data/StoryData.kt"

content = '''package com.example.data

object StoryData {
    fun getMoreStories(): List<Story> {
        return listOf(
'''

for d in data:
    title_safe = d[1].replace(' ', '%20')
    img_url = f"https://image.pollinations.ai/prompt/folklore%20mythology%20{title_safe}%20filipino%20watercolor%20illustration?width=800&height=1200&nologo=true"
    content += f'            Story(id = {d[0]}, title = "{d[1]}", description = "{d[2]}", content = "{d[3]}", isUnlocked = false, cost = 20, imageUrl = "{img_url}"),\n'
    
content += '''        )
    }

    fun getMoreQuestions(): List<Question> {
        return listOf(
'''

q_id = 21
for d in data:
    content += f'            Question(id = {q_id}, storyId = {d[0]}, questionText = "{d[4]}", optionA = "{d[5]}", optionB = "{d[6]}", optionC = "{d[7]}", optionD = "{d[8]}", correctOption = "{d[9]}"),\n'
    q_id += 1
    content += f'            Question(id = {q_id}, storyId = {d[0]}, questionText = "{d[10]}", optionA = "{d[11]}", optionB = "{d[12]}", optionC = "{d[13]}", optionD = "{d[14]}", correctOption = "{d[15]}"),\n'
    q_id += 1

content += '''        )
    }
}
'''

with open(out_file, 'w') as f:
    f.write(content)
