# OSE Damage Types

Extensão para o ruleset **Old School Essentials** do Fantasy Grounds Unity.

O ruleset traz uma lista fechada de tipos de dano (`fire`, `piercing`, `cold iron` e os outros). Ataque, Dmg Res, Dmg Vuln e Dmg Immune só reconhecem essas palavras. Esta extensão mostra essa lista e deixa a campanha acrescentar tipos novos.

## Uso

1. Coloque `OSE_DamageTypes.ext` em `extensions/`.
2. Na campanha de Old School Essentials, ative **OSE Damage Types**.
3. Na barra lateral, no grupo de ferramentas (junto de Combat Tracker e Modifiers), abra **Damage Types**. O ícone é o de fogo.
4. A lista de cima é a do ruleset. Ela não se apaga.
5. Na lista **Campaign**, use `+` e escreva o tipo. Exemplo: `plasma`.
6. O lápis mostra o botão de apagar.

O tipo entra na hora, para o host e para os jogadores. Ele fica salvo na campanha.

Na descrição de um ataque:

```text
Melee weapon attack +1 to hit; 1d8 plasma damage
```

Em Dmg Res, Dmg Vuln ou Dmg Immune:

```text
plasma
fire, plasma
```

Letras maiúsculas, acentos e pontuação são tirados. `Plasma!` vira `plasma`. Espaço e hífen ficam, então `cold iron` continua válido. Um nome que já existe no ruleset é ignorado.

Apagar um tipo tira ele dos ataques e das resistências na mesma sessão. A classificação interna de “tipo básico” só esquece esse nome quando a campanha abre de novo. O que importa para a rolagem é a lista ativa, e ela atualiza na hora.

## O que a extensão não faz

Não cria cor de dado. O tipo novo usa o dado de dano comum.

Não altera os tipos que já vêm no ruleset.

Só carrega em campanha cujo ruleset se chama exatamente `Old School Essentials`.
