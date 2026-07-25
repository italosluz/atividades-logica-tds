programa {
  funcao inicio() {
    real desconto_dia
    escreva("Qual será o desconto do dia? ")
    leia(desconto_dia)

    escreva("\n----------------------------------------\n")

    cadeia clientes[6]
    real cliente_valores[6]

    para (inteiro i = 0; i < 6; i++)
    {
      escreva("\nQual o nome do ", (i+1), "ª cliente? ")
      leia(clientes[i])
      escreva("Quanto esse cliente gastou na loja? ")
      leia(cliente_valores[i])
    }

    escreva("\n----------------------------------------\n\n")

    real lucro_dia = 0
    inteiro qdt_clientes_desconto = 0

    para (inteiro i = 0; i < 6; i++)
    {
      escreva("• ",clientes[i], " gastou R$ ", cliente_valores[i], " na loja")

      se (cliente_valores[i] > 100) // Valor superio a R$ 100,00
      {
        cliente_valores[i] = cliente_valores[i] - desconto_dia
        escreva(" e possui desconto.")
        escreva("\n   ‣ Valor corrigido: R$ ", cliente_valores[i])
        qdt_clientes_desconto = qdt_clientes_desconto + 1
      }
      escreva(".\n")
      lucro_dia = lucro_dia + cliente_valores[i]
    }

    escreva("\n----------------------------------------\n\n")

    escreva("O lucro total de hoje da loja foi de R$ ", lucro_dia, ".\n")
    escreva("A perda por causa do desconto foi de R$ ", qdt_clientes_desconto * desconto_dia, ".\n")
    escreva("O número de pessoas com desconto foi de ", qdt_clientes_desconto, ".\n")
  }
}
