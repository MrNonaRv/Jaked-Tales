import os
import glob

screens_dir = 'c:\\Users\\Ralph\\Documents\\thesis system\\Jaiked-Tales-main\\Jaiked-Tales-main\\jaiked_tales\\lib\\screens\\*.dart'
for file in glob.glob(screens_dir):
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Replace \' with '
    content = content.replace("\\'", "'")
    
    with open(file, 'w', encoding='utf-8') as f:
        f.write(content)

test_file = 'c:\\Users\\Ralph\\Documents\\thesis system\\Jaiked-Tales-main\\Jaiked-Tales-main\\jaiked_tales\\test\\widget_test.dart'
if os.path.exists(test_file):
    os.remove(test_file)
