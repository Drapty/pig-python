import random

def roll():
    min_value=1
    max_value=6
    roll= random.randint(min_value,max_value)

    return roll

value=roll()
print(value)

while True:
    players=input("Enter the number of players (1-4): ")
    if players.isdigit():
        players=int(players)
        if 2<=players<=4:
            break
        else:
            print("must be between 2 and 4")
    else:
            print("invalid")

max_score=50
players_score=[0 for treashhold in range(players) ]

while max(players_score) < max_score:

    for players_idx in range(players):
        print("\n player ",players_idx+1," turn has just started")
        print("player total score is:",players_score[players_idx],"\n")
        current_score=0

        while True:
            should_roll=input("would you like to rool (y/n): ")
            if should_roll.lower()!='y':
                
                break

            value=roll()

            if value==1:
                print("You rolled a 1, turn done")
                current_score=0
                break
            else:
                current_score+=value
                print("you rolled a a: ",value)
            
            print("current score is:",current_score)
            
            
        players_score[players_idx]+=current_score
        print("your total score is:",players_score[players_idx])

max_score=max(players_score)
player_winning=players_score.index(max_score)


print("player ",player_winning," is the winner")


    

        

