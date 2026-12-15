% база знаний об агентах

% классы агентов (10 фактов)
is_warrior(agent_001).
is_mage(agent_002).
is_rogue(agent_003).
is_shaman(agent_004).
is_paladin(agent_005).
is_ranger(agent_006).
is_druid(agent_007).
is_demon_hunter(agent_008).
is_priest(agent_009).
is_warlock(agent_010).

% полы агентов (10 фактов)
is_male(agent_001).
is_male(agent_002).
is_male(agent_003).
is_male(agent_004).
is_male(agent_005).

is_female(agent_006).
is_female(agent_007).
is_female(agent_008).
is_female(agent_009).
is_female(agent_010).

% транспорт у агента (5 фактов)
has_mount(agent_001).
has_mount(agent_002).
has_mount(agent_004).
has_mount(agent_006).
has_mount(agent_009).

% фракции агентов (8 фактов | 2 аргумента)
faction(agent_001, faction_1).
faction(agent_002, faction_1).
faction(agent_003, faction_1).
faction(agent_004, faction_2).
faction(agent_005, faction_1).
faction(agent_006, faction_2).
faction(agent_008, faction_3).
faction(agent_010, faction_2).

% уникальное снаряжение (4 факта | 2 аргумента)
weapon(agent_001, object_42).
weapon(agent_004, object_99).
weapon(agent_006, object_7).
weapon(agent_008, object_13).

% убийства агентами (2 факта | 2 аргумента)
kills(agent_001, agent_005).
kills(agent_008, agent_007).

% соююзники (1 факт | 2 аргумента)
allied_with(agent_002, agent_004).

% правила (6 штук)

% агент является "бойцом мили", если он воин, паладин или разбойник
is_melee(X) :- is_warrior(X) ; is_paladin(X) ; is_rogue(X).

% агент является "бойцом дальнего боя", если он маг, охотник или жрец
is_ranged(X) :- is_mage(X) ; is_ranger(X) ; is_priest(X).

% агент умеет лечить, если он паладин, жрец или друид
can_heal(X) :- is_paladin(X) ; is_priest(X) ; is_druid(X).

% агента стоит боятся, если у него есть оружие и он кого-то устранил
is_dangerous(X) :- weapon(X, _), kills(X, _).

% агенты враги, если принадлежат разным фракциям
are_enemies(X, Y) :- faction(X, F1), faction(Y, F2), F1 \= F2.

% агент может летать, если у него есть транспорт и он маг или друид
can_fly(X) :- has_mount(X), (is_mage(X) ; is_druid(X)).

% тест
main :-
    write('base loaded successfully'), nl.