# =====================================================================
# CAPÍTULO 3 — A PESSOA QUE MORREU
# sexta 9 → sábado 10 de outubro, 23:40 → 03:40
# O número pertence a Inês Matos, que morreu há quase um ano no Cais Velho.
# O jogador descobre-o sozinho (pesquisa), com empurrões se precisar.
# Termina com a chamada das 03:17.
# =====================================================================
@chapter ch03
@title A Pessoa Que Morreu
@start 2026-10-09 23:40

@beat setup
set chapter_n=3
rate 1
ambient night
location casa
battery 58
if flag("joao_slept_over")
  joao> {instant} vou dormir no sofa. se precisares grita
  joao> {instant} ou manda mensagem q é mais civilizado
endif
@end

# ---------------------------------------------------------------- empurrões
@beat nudge_1
@when at("00:05") and not clue("ines_number")
vibrate
unknown> Procura-me.
@end

@beat nudge_2
@when at("00:40") and not clue("ines_number")
unknown> 912 403 317.
unknown> Escreve-o. Ou tens medo do que vais encontrar?
@end

@beat nudge_3
@when at("01:30") and not clue("ines_number")
unknown> [link:vendeja_bike] Lembras-te disto? Querias comprá-la para ires para o trabalho de bicicleta. Nunca foste.
@end

# ---------------------------------------------------------------- descoberta
@beat found_number
@when clue("ines_number")
wait 2
set knows_ines_number=true
wait 20
notify contacts "Contactos" "1 contacto restaurado a partir da nuvem: Inês Matos"
contact ines
clue contact_restored
@end

@beat found_death
@when clue("news_death") or visited("memorial") or visited("jornal_morte")
set knows_ines_dead=true
@end

@beat confront_dead
@when flag("knows_ines_dead") and flag("knows_ines_number") and read("unknown")
wait 2
choice unknown c3_dead
  > A Inês Matos morreu há um ano. | set c3_said=dead
  > És a Inês? | set c3_said=ines
  > Quem quer que sejas, isto é doentio. | set c3_said=sick
end
wait 5
if vs("c3_said") == "ines"
  typing unknown unknown 6
  wait 2
  if v("prev_endings") >= 1
    unknown> Faz quatro dias que me perguntas isso. E quarenta e oito vezes.
  else
    unknown> Faz quatro dias que me perguntas isso.
  endif
  set loop_hint_1=true
  clue loop_hint_days
elif vs("c3_said") == "dead"
  unknown> Eu sei.
else
  unknown> Doentio é não te lembrares.
endif
wait 6
unknown> Tu estavas lá.
set unknown_said_there=true
choice unknown c3_there
  > Eu estava em casa. A dormir. | set c3_there=denial
  > Não me lembro dessa noite. | set c3_there=honest
  > [Não responder]
end
wait 6
if vs("c3_there") == "denial"
  unknown> Foi isso que te disseram.
elif vs("c3_there") == "honest"
  unknown> Eu sei. Eu também não me lembro de tudo.
  wait 3
  unknown> Lembro-me do frio.
endif
clue unknown_says_there
@end

# a encomenda da "I." (cap. 2) faz sentido: ela morreu no dia em que a ia levantar
@beat slip_payoff
@when flag("knows_ines_dead") and flag("c2_slip_done") and since("found_death", 40)
if vs("c2_slip") == "kept"
  world think O papel da livraria ainda está no bolso do casaco. «Reservado — I. — levantar 14/10». Ela morreu no dia 14. A letra redonda. É a letra dela.
  wait 6
  vibrate
  unknown> Era para ti.
  wait 3
  unknown> Ia levantá-lo de manhã. Depois do cais.
  set slip_understood=true
elif vs("c2_slip") == "shelf"
  wait 4
  unknown> O livro ainda está na estante?
  wait 3
  unknown> Alguém vai levá-lo.
else
  wait 4
  unknown> Deitaste fora o meu livro.
  wait 4
  unknown> Não faz mal. Eu também já não o ia ler.
endif
@end

# ---------------------------------------------------------------- Rui
@beat rui_open
@when phone("rui_known") and app() == "messages:rui"
choice rui c3_rui
  > Olá Rui. Sou o Daniel Reis. Trabalhava com a tua irmã. | set rui_intro=work
  > Rui, estou a receber mensagens do número da Inês. | set rui_intro=messages
  > [Fechar a conversa] | set rui_intro=none
end
if vs("rui_intro") != "none"
  wait 25
  rui> Como é que tens o meu número
  wait 4
  rui> Daniel Reis.
  rui> Eu sei quem tu és. Eras o rapaz dela.
  wait 3
  if vs("rui_intro") == "messages"
    rui> O telemóvel dela nunca apareceu. A polícia disse que caiu ao mar com ela.
    clue phone_missing
    wait 3
    rui> Se isto é alguma brincadeira eu parto-te a cara. Ouviste?
  else
    rui> Não me escrevas.
  endif
  choice rui c3_rui2
    > Não é brincadeira. Também quero saber o que aconteceu. | set rui_c3=sincere inc trust_rui 1
    > Desculpa. Não volto a incomodar. | set rui_c3=retreat
  end
  wait 12
  if vs("rui_c3") == "sincere"
    rui> Tu sabes o que aconteceu. Tu estavas com ela nessa noite.
    rui> Toda a gente sabe.
    clue rui_accuses
    wait 4
    rui> Não me escrevas mais.
  endif
  set talked_rui3=true
endif
@end

@beat rui_voicemail
@when beat("rui_open") and flag("talked_rui3") and at("02:40")
calllog rui missed 02:39
voicemail vm_rui_angry
@end

# ---------------------------------------------------------------- João no sofá
@beat joao_sofa
@when flag("joao_slept_over") and at("01:30")
joao> tas acordado? ouvi o teu telemovel a vibrar
@end

@beat joao_sofa_talk
@when beat("joao_sofa") and read("joao")
wait 1
choice joao c3_joao
  > Conheceste uma rapariga chamada Inês Matos? | set asked_joao_ines=true
  > Não consigo dormir | set asked_joao_ines=false
end
wait 4
if flag("asked_joao_ines")
  joao> a rapariga do cais?
  wait 5
  joao> de vista. ia ao bar as vezes
  joao> porque
  set joao_lied_ines=true
  choice joao c3_joao2
    > O número que me manda mensagens era dela | set told_joao_number=true
    > Por nada | set told_joao_number=false
  end
  wait 5
  if flag("told_joao_number")
    joao> dani
    joao> isso nao pode ser
    joao> vou ai ao quarto
    wait 6
    joao> {instant} esquece. ouvi-te a ressonar. tas a dormir. entao quem é que ta a escrever do teu telemovel
    set joao_heard_snoring=true
    clue joao_heard_snoring
  endif
else
  joao> eu tb nao. o teu sofa tem uma mola assassina
endif
@end

# ---------------------------------------------------------------- a Sofia no turno da noite
# só se no cap. 1 lhe disseste que acordas sempre "às 3 e tal"
@beat sofia_night
@when at("02:35") and flag("told_sofia_317") and not coop()
sofia> Pausa do turno. 2 e 35
sofia> Disseste-me que acordavas sempre às 3 e tal. Estás acordado, mano?
@end

@beat sofia_night_reply
@when beat("sofia_night") and read("sofia")
wait 1
choice sofia c3_sofia_night
  > Estou. Não consigo dormir | set sofia_night=awake
  > Ficas comigo até passar das 3? | set sofia_night=stay
  > Estava a dormir. Vai trabalhar | set sofia_night=lie
end
wait 3
if vs("sofia_night") == "stay"
  sofia> Fico. Tenho quarenta minutos de pausa e um café de máquina que sabe a pneu
  sofia> Escreve-me qualquer coisa de cinco em cinco minutos. Se não escreveres, fico a olhar para o ecrã até escreveres
  set sofia_watch=true
elif vs("sofia_night") == "awake"
  sofia> Eu sei. Estás online há duas horas
  sofia> Põe o telemóvel longe da cama. Digo isto aos doentes e eles também não fazem
else
  sofia> Mentiroso. Estás online
  sofia> Pronto. Volto para o piso. Gosto de ti
endif
@end

# ela vê o que tu não consegues provar: o telemóvel esteve mesmo em chamada
@beat sofia_saw_call
@when flag("sofia_watch") and answered("c3_ines")
wait 20
sofia> Daniel?
sofia> O teu estado diz "em chamada"
sofia> Com quem é que estás a falar às 3 da manhã?
choice sofia c3_sofia_who
  > Ligaram-me. Do número das mensagens | set told_sofia_call=true
  > Com ninguém | set told_sofia_call=false
end
wait 5
if flag("told_sofia_call")
  sofia> Do número que te anda a mandar fotografias?
  wait 6
  sofia> Não. Não me expliques agora. Às 8 saio e ligo-te. Atende, mano
else
  sofia> "Com ninguém" e a app diz que estiveste em chamada agora mesmo
  sofia> Amanhã falamos. A sério
endif
clue sofia_saw_call
@end

@beat sofia_missed_call
@when flag("sofia_watch") and missed("c3_ines")
wait 30
sofia> O teu telemóvel tocou? Estavas online às 3 e 17 e depois desapareceste
sofia> Diz-me só que estás bem
@end

# ---------------------------------------------------------------- silêncio
@beat watched
@when at("02:20")
world presence near 120
@end

@beat restart_mark
@when beat("setup") and v("deaths_ch03") >= 1 and since("setup", 20)
world think O roupeiro está entreaberto. Fechei-o antes de me deitar. Fecho-o sempre.
@end

@beat silence
@when at("02:58")
ambient off
wait 1
ambient hum
@end

@beat dread
@when at("03:10")
ambient dread
@end

# ---------------------------------------------------------------- 03:17
@beat the_call
@when at("03:17")
if phone("ines_contact") or clue("contact_restored")
  call ines id=c3_ines ring=22
    [sfx sea]
    - (o mar)
    wait 2.5
    ines: Daniel? | 1.8
    wait 2
    ines: ...Daniel, estás aí? | 2.2
    [sfx breath]
    wait 2
    ines: Eu não consigo ver nada. | 2.4
    wait 1.5
    ines: Está tão frio. | 2.5
    [sfx glitch]
    - (a chamada cai)
  end
else
  call unknown id=c3_ines ring=22
    [sfx sea]
    - (o mar)
    wait 2.5
    unknown: Daniel? | 1.8
    wait 2
    unknown: ...Daniel, estás aí? | 2.2
    [sfx breath]
    wait 2
    unknown: Eu não consigo ver nada. | 2.4
    wait 1.5
    unknown: Está tão frio. | 2.5
    [sfx glitch]
    - (a chamada cai)
  end
endif
if answered("c3_ines")
  achieve answered_dead
  clue call_from_dead
  wait 3
  if v("deaths_ch03") >= 1
    unknown> Outra vez.
    wait 2
  endif
  unknown> Guarda o telemóvel.
  wait 2
  unknown> Há alguém no corredor.
  world presence hunt 45
else
  wait 4
  voicemail vm_ines_317
  world presence stalk 40
endif
ambient night
@end

@beat after_call
@when beat("the_call")
wait 12
unknown> Desculpa.
wait 3
unknown> Não era para ser assim.
wait 8
unknown> Dorme. Amanhã procuras melhor.
wait 12
unknown> {instant} [photo:IMG_0317]
wait 4
unknown> Quarta-feira.
set got_future_photo=true
checkpoint
wait 10
@end

@beat end_ch3
@when beat("after_call") and (beat("confront_dead") or at("03:35"))
wait 4
lock
wait 2
endchapter
@end

@call joao c3_call_joao
@when flag("joao_slept_over")
- (ouves o telemóvel dele tocar na sala. Ele atende a bocejar.)
joao: tas a ligar-me de dentro de casa? | 2
joao: vou ai. | 1.5
@end

# ---------------------------------------------------------------- a Marta também não dorme
@beat marta_night
@when at("00:25")
marta> desculpa a hora. estou a corrigir testes e ouvi o teu nome
marta> não, mentira. estou a corrigir testes e lembrei-me de ti. o João disse que hoje ias ao quiz e depois desapareceste do grupo
@end

@beat marta_night_reply
@when beat("marta_night") and read("marta")
wait 1
choice marta c3_marta
  > Marta, lembras-te de uma rapariga chamada Inês? Ia ao Farol. | set asked_marta_ines=true
  > Estou bem. Só não consigo dormir. | set asked_marta_ines=false
end
wait 5
if flag("asked_marta_ines")
  marta> a Inês da Lumen? claro
  marta> era tua amiga. vocês estavam sempre os dois ao balcão a discutir livros
  marta> fizeste-lhe uma playlist nos anos dela. ela pôs a tocar no bar e tu ficaste vermelho
  wait 4
  marta> Daniel... tu não te lembras disso?
  clue marta_remembers_them
else
  marta> somos dois. boa noite querido
endif
@end

# ---------------------------------------------------------------- ECO Care (o bem-estar que vigia)
@beat eco_care_3
@when at("02:10")
notify settings "ECO Care" "Notámos que está acordado às 02:10. Experimente respirar: inspire 4 segundos, expire 6."
set eco_care_1=true
@end

# ---------------------------------------------------------------- o João a fechar o bar
@beat joao_closing
@when at("01:15") and not flag("joao_slept_over")
joao> a fechar. tudo bem ai? o gajo de capuz voltou?
@end

@beat joao_closing_reply
@when beat("joao_closing") and read("joao")
wait 1
choice joao c3_joao_close
  > O número que me escreve era de uma rapariga que morreu no Cais Velho. | set told_joao_dead=true
  > Não voltou. Vai descansar. | set told_joao_dead=false
end
wait 12
if flag("told_joao_dead")
  joao> ...
  wait 6
  joao> a inês
  joao> é isso? a inês matos?
  choice joao c3_joao_how
    > Como é que sabes o nome? | set joao_slip=true
    > Sim. Conhecias? | set joao_slip=false
  end
  wait 10
  if flag("joao_slip")
    joao> toda a gente na salgueira sabe o nome dela dani
    joao> foi a única pessoa que morreu no cais em 20 anos
  else
    joao> de vista. ia ao bar
  endif
  wait 4
  joao> amanha passo ai. nao respondas a esse numero. a serio
  set joao_lied_ines=true
else
  joao> boa noite dani
endif
@end

# ---------------------------------------------------------------- depois da chamada
@beat after_call_talk
@when beat("after_call") and read("unknown")
wait 4
choice unknown c3_after
  > Onde estás? | set c3_after=where
  > O que queres de mim? | set c3_after=what
  > [Desligar o ecrã e tentar dormir] | set c3_after=sleep
end
wait 8
if vs("c3_after") == "where"
  unknown> No sítio onde me deixaste.
  wait 4
  unknown> Não é uma acusação. É uma morada.
elif vs("c3_after") == "what"
  unknown> Que te lembres.
  wait 3
  unknown> Só isso. Eu sei que é muito.
else
  screenoff 5
  wait 4
  unknown> Também eu.
endif
@end
