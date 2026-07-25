programa 
{
inclua biblioteca Texto
inclua biblioteca Util
  funcao inicio() 
  {
    cadeia nome
    cadeia e_vegano
    cadeia e_saudavel

    cadeia cardapio_padrao[] = {"Bife Acebolado com Arroz e Farofa", "Picadinho de Carne com Ovo Frito", "Strogonoff de Frango ou Carne", "Parmegiana (Frango ou Carne)"}
    cadeia cardapio_vegano[] = {"Moqueca de banana-da-terra", "Strogonoff de cogumelos", "Hambúrguer de grão-de-bico", "Escondidinho de palmito"}
    cadeia cardapio_saudavel[] = {"Risoto de Quinoa com Cogumelos", "Espinafre com Tomate", "Mix de Folhas com Palmito e Sementes", "Panqueca Fit de Aveia"}
    cadeia cardapio_saudavel_carne[] = {"Salada Proteica de Frango", "Omelete de Espinafre com Tomate", "Filé de Tilápia com Legumes no Vapor", "Ovos mexidos com tomate"}

    escreva("----------------Bem-vindo ao restaurante----------------\n\n")

    cadeia opcoessn[] = {"sim", "não", "nao"}

    escreva("Qual o nome do cliente? ")
    leia(nome)

    escreva("Deseja uma sugestão saúdavel? (Sim/não) ")
    e_saudavel = recebe(opcoessn)

    escreva("Deseja uma sugestão vegana? (Sim/não) ")
    e_vegano = recebe(opcoessn)

    escreva("\n--------------------Sugestão de prato-------------------\n\n")

    inteiro comida_sorteada = Util.sorteia(0, 3)

    cadeia recomendacao_comida

    se (e_saudavel == "sim")
    {
      se(e_vegano == "sim")
      {
        recomendacao_comida = cardapio_saudavel[comida_sorteada]
      } senao
      {
        recomendacao_comida = cardapio_saudavel_carne[comida_sorteada]
      }
    } senao
    {
      se(e_vegano == "sim")
      {
        recomendacao_comida = cardapio_vegano[comida_sorteada]
      } senao
      {
        recomendacao_comida = cardapio_padrao[comida_sorteada]
      }
    }
    escreva("Para nosso(a) cliente ", nome, " a nossa\n")
    escreva("recomendação de prato é o(a) ", recomendacao_comida, ".")

    escreva("\n\n-------------------Forma de pagamento-------------------\n\n")

    cadeia opcoespag[] = {"cartao", "cartão", "dinheiro"}
    cadeia formapag

    escreva("Qual a forma de pagamento? (Cartão/dinheiro) ")
    formapag = recebe(opcoespag)

    se (formapag == "dinheiro")
    {
      escreva("Você recebeu 15% de desconto. Volte sempre!")
    } senao {
      escreva("Obrigado por comprar conosco, volte sempre!")
    }

    desenharlinha()

  }

  funcao desenharlinha() 
  {
    escreva("\n\n--------------------------------------------------------\n\n")
  }

  funcao cadeia recebe(cadeia lista[] ) 
  {
    cadeia entrada
    leia(entrada)
    entrada = Texto.caixa_baixa(entrada)

    enquanto(nao existe_na_lista(lista, entrada))
    {
      escreva("Erro! Por favor digite um argumento válido: ")
      leia(entrada)
    }
    retorne entrada
  }

  funcao logico existe_na_lista(cadeia lista[], cadeia item_procurado)
	{
		inteiro tamanho = Util.numero_elementos(lista)

		para (inteiro i = 0; i < tamanho; i++)
		{
			se (lista[i] == item_procurado)
			{
				retorne verdadeiro
			}
		}

		retorne falso
	}
}