# GuitarLua

Protótipo jogável de jogo de ritmo em 4 pistas inspirado em *Guitar Hero*, desenvolvido em **Lua** com o framework **LÖVE (Love2D)**.

> **Status do projeto:** Protótipo inicial — focado em validar a queda das notas, detecção de acerto, pontuação e sistema de combo. Ainda sem trilha sonora sincronizada ou efeitos sonoros.

---

## Controles

| Tecla | Pista | Cor |
| :---: | :---: | :--- |
| `A` | 1 | Verde |
| `S` | 2 | Vermelho |
| `J` | 3 | Amarelo |
| `K` | 4 | Azul |

---

## O que já está funcionando

* **4 pistas coloridas** com resposta visual ao pressionar e soltar cada tecla.
* **Geração contínua de notas** em intervalos regulares (`spawnInterval`).
* **Janela de acerto** baseada na proximidade da nota com a linha alvo (`hitLineY` ± `hitWindow`).
* **Sistema de pontuação e combo** com multiplicador a cada 5 acertos seguidos.
* **Feedback imediato na tela** (`ACERTOU!`, `FORA DE TEMPO!` e `ERROU!`).

---

## Como executar

1. Instale o **[LÖVE (Love2D)](https://love2d.org/)** (versão 11.x ou superior).
2. Clone este repositório ou baixe os arquivos (garantindo que o código principal esteja como `main.lua`).
3. Rode o projeto apontando a pasta para o LÖVE:

```bash
love .
