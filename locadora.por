programa {

  inclua biblioteca Util --> u

  funcao inicio() {
    
    inteiro opcaoEscolhida, opcaoEscolhida2, quantidadeTotal = 0, quantidadeDisponiveis = 0, quantidadeAlugados = 0
    cadeia nomes[100], anos[100], generos[100], status[100]
    logico voltar = falso

        // Opção de teste da locadora
        /* nomes[0] = "O Poderoso Chefão"
        nomes[1] = "Titanic"
        nomes[2] = "Interestelar"
        nomes[3] = "A Origem"
        nomes[4] = "Pantera Negra"

        anos[0] = "1972"
        anos[1] = "1997"
        anos[2] = "2014"
        anos[3] = "2010"
        anos[4] = "2018"

        generos[0] = "Drama"
        generos[1] = "Romance"
        generos[2] = "Ficção"
        generos[3] = "Ação"
        generos[4] = "Ação"

        status[0] = "Disponível"
        status[1] = "Disponível"
        status[2] = "Disponível"
        status[3] = "Disponível"
        status[4] = "Disponível" 

        quantidadeDisponiveis = 5
        quantidadeTotal = 5 */
      

      // Menu de opções
    enquanto (opcaoEscolhida!=1 e opcaoEscolhida!=2 e opcaoEscolhida!=3 e opcaoEscolhida!=4 e opcaoEscolhida!=5 e opcaoEscolhida!=6 e opcaoEscolhida!=7 ou voltar==verdadeiro) {
      voltar = falso
      limpa()
      escreva("_______________________________________\n")
      escreva("|                                     |\n")
      escreva("|            MENU LOCADORA            |\n|                                     |\n|-------------------------------------|\n|                                     |\n|        1. Adicionar um filme        |\n|        2. Alugar um filme           |\n|        3. Devolver um filme         |\n|        4. Excluir um filme          |\n|        5. Ver lista de filmes       |\n|        6. Buscar um filme           |\n|        7. Alterar filme             |\n|        8. Sair                      |\n")
      escreva("|                                     |\n")
      escreva("‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\n\n")
      escreva("Digite o número da opção que você deseja: ")
      leia(opcaoEscolhida)

      // Função de adicionar filmes
      se (opcaoEscolhida==1) {
        faca {
          limpa()
          escreva("Digite o nome do filme que você deseja adicionar: ")
          leia(nomes[quantidadeTotal])
          escreva("Digite o gênero do filme que você deseja adicionar: ")
          leia(generos[quantidadeTotal])
          escreva("Digite o ano do filme que você deseja adicionar: ")
          leia(anos[quantidadeTotal])
          status[quantidadeTotal] = "Disponível"
          quantidadeTotal++
          quantidadeDisponiveis++

          faca {
            limpa()
            escreva("Filme adicionado com sucesso!\n\nO que deseja fazer agora?\n1. Adicionar mais filmes\n2. Voltar\n\n")
            leia(opcaoEscolhida2)

            se (opcaoEscolhida2==2) {
              voltar = verdadeiro
            }
          } enquanto (opcaoEscolhida2!=1 e opcaoEscolhida2!=2)
        } enquanto (opcaoEscolhida2==1)
        
      }
      
      // Função de alugar filmes
      se (opcaoEscolhida==2) {
        se (quantidadeDisponiveis>0) {
            limpa()
            para (inteiro i = 0; i<quantidadeTotal; i++) {
              se (status[i]=="Disponível") {
             escreva("Filme ", i+1, ": ", nomes[i], "\n")
              }
            }

             escreva("\nQual filme você deseja alugar?\n\n")
             leia(opcaoEscolhida2)
        
           se(opcaoEscolhida2<=quantidadeDisponiveis e opcaoEscolhida2>0 e status[opcaoEscolhida2-1]!="Alugado") {
              status[opcaoEscolhida2-1] = "Alugado"
              quantidadeDisponiveis--
              quantidadeAlugados++
              escreva("\nFilme alugado com sucesso!!\n\n")
              u.aguarde(2000)
              voltar = verdadeiro
            } senao {
                escreva("\nOpção inválida!!\n\n")
                u.aguarde(2000)
                voltar = verdadeiro
              }
        } senao {
            escreva("\nNão há filmes disponíveis!!\n")
            u.aguarde(2000)
            voltar = verdadeiro
          }
      }

      // Função de devolver filmes
      se (opcaoEscolhida==3) {
        se (quantidadeAlugados>0) {
            limpa()
            para (inteiro i = 0; i<quantidadeTotal; i++) {
              se (status[i]=="Alugado") {
             escreva("Filme ", i+1, ": ", nomes[i], "\n")
              }
            }

             escreva("\nQual filme você deseja devolver?\n\n")
             leia(opcaoEscolhida2)
        
           se(opcaoEscolhida2<=quantidadeTotal e opcaoEscolhida2>0 e status[opcaoEscolhida2-1]!="Disponível") {
              status[opcaoEscolhida2-1] = "Disponível"
              quantidadeDisponiveis++
              quantidadeAlugados--
              escreva("\nFilme devolvido com sucesso!!\n\n")
              u.aguarde(2000)
              voltar = verdadeiro
            } senao {
                escreva("\nOpção inválida!!\n\n")
                u.aguarde(2000)
                voltar = verdadeiro
              }
        } senao {
            escreva("\nNão há filmes alugados!!\n")
            u.aguarde(2000)
            voltar = verdadeiro
          }
      }

      // Função de excluir filmes
      se (opcaoEscolhida==4) {
        se (quantidadeTotal>0) {
            limpa()
            para (inteiro i = 0; i<quantidadeTotal; i++) {
             escreva("Filme ", i+1, ": ", nomes[i], "\n")
            }

             escreva("\nQual filme você deseja excluir?\n\n")
             leia(opcaoEscolhida2)
        
            se (opcaoEscolhida2<=quantidadeTotal e opcaoEscolhida2>0) {
              se (status[opcaoEscolhida2-1]=="Alugado") {
                escreva("\nEsse filme está alugado, não pode ser excluído!!\n\n")
                u.aguarde(2500)
                voltar = verdadeiro
              } senao {
                para (inteiro i = opcaoEscolhida2-1; i<quantidadeTotal; i++) {
                nomes[i] = nomes[i+1]
                generos[i] = generos[i+1]
                anos[i] = anos[i+1]
                status[i] = status[i+1]
              }
              quantidadeTotal--
              quantidadeDisponiveis--
              escreva("\nFilme excluído com sucesso!!\n\n")
              u.aguarde(2000)
              voltar = verdadeiro
              } 
            } senao {
              escreva("\nOpção inválida!!\n\n")
              u.aguarde(2000)
              voltar = verdadeiro
            }
        } senao {
            escreva("\nNão há filmes cadastrados!\n")
            u.aguarde(2000)
            voltar = verdadeiro
          }
      }

      // Função de listar filmes
      se (opcaoEscolhida==5) {
        se (quantidadeTotal>0) {
          faca {
            limpa()
            para (inteiro i = 0; i<quantidadeTotal; i++) {
             escreva("Filme ", i+1, ": ", nomes[i], " (", generos[i] ," - ", anos[i],")",": ",status[i], "\n")
            }

             escreva("\n1. Voltar\n\n")
             leia(opcaoEscolhida2)
        
           se(opcaoEscolhida2==1) {
              voltar = verdadeiro
            }
          } enquanto (opcaoEscolhida2!=1)
        } senao {
            escreva("\nNão há filmes cadastrados!\n")
            u.aguarde(2000)
            voltar = verdadeiro
          }
      }
      
      // Função de buscar filmes
      se (opcaoEscolhida==6) {
        cadeia pesquisa
        faca {
          limpa()
          escreva("Escolha o método de busca:\n1. Nome\n2. Gênero\n3. Ano\n\n")
          leia(opcaoEscolhida2)
        } enquanto (opcaoEscolhida2<1 ou opcaoEscolhida2>3)

        se(opcaoEscolhida2==1) {
          escreva("\nNomes disponíveis:\n")
          para (inteiro i = 1; i<quantidadeTotal+1; i++) {
            se (nomes[i]!=nomes[i-1]) {
              escreva(nomes[i-1], "\n")
            }
          }
          escreva("\nEscreva o nome do filme: ")
          leia(pesquisa)

            inteiro contadorFilmes = 0

            faca{
              limpa()
              para (inteiro i = 0; i<quantidadeTotal; i++) {
                se (nomes[i]==pesquisa) {
                  contadorFilmes++
                   escreva("\nFilme: ", nomes[i], "\nAno de lançamento: ", anos[i], "\nGênero: ", generos[i], "\n\n")
                 }     
              }   

              se (contadorFilmes>0) { 
                escreva("1. Voltar\n\n") 
                leia(opcaoEscolhida2)
                se (opcaoEscolhida2==1) {
                  voltar = verdadeiro
                }
              }

              se (contadorFilmes==0) {
                escreva("\nSem resultados encontrados!!\n\n")
                u.aguarde(2000)
                voltar = verdadeiro
              }
            } enquanto (opcaoEscolhida2!=1 e voltar==falso)
        }

        se(opcaoEscolhida2==2) {
          escreva("\nGêneros disponíveis:\n")
          para (inteiro i = 1; i<quantidadeTotal+1; i++) {
            se (generos[i]!=generos[i-1]) {
              escreva(generos[i-1], "\n")
            }
          }
          escreva("\nEscreva o gênero do filme: ")
          leia(pesquisa)

            inteiro contadorFilmes = 0

            faca {
              limpa()
              para (inteiro i = 0; i<quantidadeTotal; i++) {
                se (generos[i]==pesquisa) {
                  contadorFilmes++
                  escreva("\nFilme: ", nomes[i], "\nAno de lançamento: ", anos[i], "\nGênero: ", generos[i], "\n\n")
                }     
              }

              se (contadorFilmes>0) { 
                escreva("1. Voltar\n\n") 
                leia(opcaoEscolhida2)
                se (opcaoEscolhida2==1) {
                  voltar = verdadeiro
                }
              }

              se (contadorFilmes==0) {
                escreva("\nSem resultados encontrados!!\n\n")
                u.aguarde(2000)
                voltar = verdadeiro
              }
            } enquanto (opcaoEscolhida2!=1 e voltar==falso) 
        }

        se(opcaoEscolhida2==3) {
          escreva("\nAnos disponíveis:\n")
          para (inteiro i = 1; i<quantidadeTotal+1; i++) {
            se (anos[i]!=anos[i-1]) {
              escreva(anos[i-1], "\n")
            }
          }
          escreva("\nEscreva o ano do filme: ")
          leia(pesquisa)

            inteiro contadorFilmes = 0

            faca {
              limpa ()
              para (inteiro i = 0; i<quantidadeTotal; i++) {
               se (anos[i]==pesquisa) {
                 contadorFilmes++
                 escreva("\nFilme: ", nomes[i], "\nAno de lançamento: ", anos[i], "\nGênero: ", generos[i], "\n\n")
                }     
              }

              se (contadorFilmes>0) {
                escreva("1. Voltar\n\n") 
                leia(opcaoEscolhida2)
                se (opcaoEscolhida2==1) {
                   voltar = verdadeiro
                } 
              }

              se (contadorFilmes==0) {
                limpa()
                escreva("\nSem resultados encontrados!!\n\n")
                u.aguarde(2000)
                voltar = verdadeiro
              }
            } enquanto (opcaoEscolhida2!=1 e voltar==falso)
        }
      }

      // Função de alterar filmes
      se (opcaoEscolhida==7) {
        inteiro filmeEscolhido
        cadeia alterarFilmes
        faca {
          limpa()
          escreva ("Qual filme você deseja alterar?\n\n")
          para (inteiro i = 0; i<quantidadeTotal; i++) {
            escreva("Filme ", i+1, ": ", nomes[i], " - ",status[i], "\n")
          }
        
          escreva("\n")
          leia(filmeEscolhido)

        } enquanto (filmeEscolhido<1 ou filmeEscolhido>quantidadeTotal)

        se (filmeEscolhido>0 e filmeEscolhido<=quantidadeTotal) {
          escreva("\nO que você deseja alterar?\n1. Nome\n2. Ano\n3. Gênero\n\n")
          leia(alterarFilmes)
          se (alterarFilmes==1) {
            escreva("Digite o novo nome do filme: ")
            leia(nomes[filmeEscolhido-1])
            escreva("Nome alterado com sucesso!!")
            u.aguarde(1000)
            voltar = verdadeiro
          } senao se (alterarFilmes==2) {
              escreva("Digite o novo ano do filme: ")
              leia(anos[filmeEscolhido-1])
              escreva("Ano alterado com sucesso!!")
              u.aguarde(1000)
              voltar = verdadeiro
            } senao se (alterarFilmes==3) {
                escreva("Digite o novo gênero do filme: ")
                leia(generos[filmeEscolhido-1])
                escreva("Gênero alterado com sucesso!!")
                u.aguarde(1000)
                voltar = verdadeiro
              } senao {
                  escreva("\nOpção inválida!!\n")
                  u.aguarde(1000)
                  voltar = verdadeiro
                }
        }
      }

      // Função de sair da locadora
      se (opcaoEscolhida==8) {
        pare
      }
    }
  }
}
