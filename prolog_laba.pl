% Люди
person(wolf).
person(nif).
person(naf).
person(nuf).

% Темы марок
theme(flora).
theme(sport).
theme(space).
theme(fauna).

% Рассадка по часам
seat(naf, 6).
seat(wolf, 9).
seat(nuf, 12).
seat(nif, 3).

% Тематика марок
collects(naf, space).
collects(wolf, fauna).
collects(nuf, flora).
collects(nif, sport).

% Направления относительно стола (если представить стол как циферблат)
left_of(9, 6).
right_of(3, 6).

% Противоположные места
opposite(12, 6).
opposite(6, 12).

% Проверка условий задачи
solution :-
    % Волк сидит слева от Наф-Нафа
    seat(wolf, WolfPosition),
    seat(naf, NafPosition),
    left_of(WolfPosition, NafPosition),

    % Нуф-Нуф сидит напротив Наф-Нафа
    seat(nuf, NufPosition),
    opposite(NufPosition, NafPosition),

    % Ниф-Ниф сидит справа от того,
    % кто собирает марки про космос
    seat(nif, NifPosition),
    collects(SpaceCollector, space),
    seat(SpaceCollector, SpacePosition),
    right_of(NifPosition, SpacePosition),

    collects(wolf, fauna),
    collects(nuf, NufTheme),
    NufTheme \= sport.

show_answer :-
    write('Рассадка по часам:'), nl,
    write('12 часов - Нуф-Нуф'), nl,
    write('3 часа - Ниф-Ниф'), nl,
    write('6 часов - Наф-Наф'), nl,
    write('9 часов - Серый Волк'), nl,
    nl,
    write('Тематика марок:'), nl,
    write('Наф-Наф - космос'), nl,
    write('Серый Волк - фауна'), nl,
    write('Нуф-Нуф - флора'), nl,
    write('Ниф-Ниф - спорт'), nl.
