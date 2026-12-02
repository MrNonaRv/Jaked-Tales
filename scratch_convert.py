import re
import os

def convert():
    kt_repo = open('c:\\Users\\Ralph\\Documents\\thesis system\\Jaiked-Tales-main\\Jaiked-Tales-main\\app\\src\\main\\java\\com\\example\\data\\JaikedRepository.kt', 'r', encoding='utf-8').read()
    kt_data = open('c:\\Users\\Ralph\\Documents\\thesis system\\Jaiked-Tales-main\\Jaiked-Tales-main\\app\\src\\main\\java\\com\\example\\data\\StoryData.kt', 'r', encoding='utf-8').read()

    # Extract stories from repo
    repo_stories = re.findall(r'Story\(\s*id\s*=\s*(\d+),\s*title\s*=\s*"(.*?)",\s*description\s*=\s*"(.*?)",\s*content\s*=\s*"""(.*?)""",\s*isUnlocked\s*=\s*(.*?),\s*cost\s*=\s*(\d+),\s*imageUrl\s*=\s*"(.*?)"\s*\)', kt_repo, re.DOTALL)
    
    # Extract stories from data
    data_stories = re.findall(r'Story\(id\s*=\s*(\d+),\s*title\s*=\s*"(.*?)",\s*description\s*=\s*"(.*?)",\s*content\s*=\s*"(.*?)",\s*isUnlocked\s*=\s*(.*?),\s*cost\s*=\s*(\d+),\s*imageUrl\s*=\s*"(.*?)"\)', kt_data, re.DOTALL)

    # Extract questions from repo
    repo_questions = re.findall(r'val q\d+ = Question\((\d+),\s*(\d+),\s*"(.*?)",\s*"(.*?)",\s*"(.*?)",\s*"(.*?)",\s*"(.*?)",\s*"(.*?)"\)', kt_repo, re.DOTALL)
    
    # Extract questions from data
    data_questions = re.findall(r'Question\(id\s*=\s*(\d+),\s*storyId\s*=\s*(\d+),\s*questionText\s*=\s*"(.*?)",\s*optionA\s*=\s*"(.*?)",\s*optionB\s*=\s*"(.*?)",\s*optionC\s*=\s*"(.*?)",\s*optionD\s*=\s*"(.*?)",\s*correctOption\s*=\s*"(.*?)"\)', kt_data, re.DOTALL)

    out_dir = 'c:\\Users\\Ralph\\Documents\\thesis system\\Jaiked-Tales-main\\Jaiked-Tales-main\\jaiked_tales\\lib\\data'
    os.makedirs(out_dir, exist_ok=True)
    
    with open(os.path.join(out_dir, 'story_data.dart'), 'w', encoding='utf-8') as f:
        f.write("import '../models/models.dart';\n\n")
        f.write("class StoryData {\n")
        f.write("  static List<Story> getStories() {\n")
        f.write("    return [\n")
        
        for s in repo_stories + data_stories:
            content = s[3].replace('\n', '\\n').replace('"', '\\"')
            f.write(f'      Story(id: {s[0]}, title: "{s[1]}", description: "{s[2]}", content: "{content}", isUnlocked: {s[4]}, cost: {s[5]}, imageUrl: "{s[6]}"),\n')
        
        f.write("    ];\n")
        f.write("  }\n\n")
        
        f.write("  static List<Question> getQuestions() {\n")
        f.write("    return [\n")
        
        for q in repo_questions + data_questions:
            qText = q[2].replace('"', '\\"')
            oA = q[3].replace('"', '\\"')
            oB = q[4].replace('"', '\\"')
            oC = q[5].replace('"', '\\"')
            oD = q[6].replace('"', '\\"')
            f.write(f'      Question(id: {q[0]}, storyId: {q[1]}, questionText: "{qText}", optionA: "{oA}", optionB: "{oB}", optionC: "{oC}", optionD: "{oD}", correctOption: "{q[7]}"),\n')
            
        f.write("    ];\n")
        f.write("  }\n")
        f.write("}\n")

if __name__ == '__main__':
    convert()
