# Exemplo de concorrência com processos em Elixir

defmodule ConcorrenciaExemplo do
  # Função para simular um trabalho que leva algum tempo
  def trabalho_longo(nome, duracao) do
    Process.sleep(duracao)
    IO.puts("Processo #{nome} concluído após #{duracao}ms")
    {:ok, nome, duracao}
  end

  # Função para demonstrar envio e recepção de mensagens entre processos
  def receptor(nome) do
    receive do
      {:mensagem, conteudo} ->
        IO.puts("#{nome} recebeu: #{conteudo}")
        receptor(nome)
      :fim ->
        IO.puts("#{nome} finalizado")
    end
  end
end

IO.puts("=== Demonstração de Concorrência em Elixir ===")

# Exemplo 1: Criando processos concorrentes com spawn
IO.puts("\n1. Usando spawn para criar processos concorrentes:")
_ = for n <- 1..5 do
  spawn(fn -> ConcorrenciaExemplo.trabalho_longo("Processo-#{n}", :rand.uniform(3000)) end)
end

# Aguarda um tempo para os processos terminarem
Process.sleep(4000)

# Exemplo 2: Usando spawn_monitor para monitorar processos (em vez de spawn_link)
IO.puts("\n2. Usando spawn_monitor para monitorar processos:")
spawn_monitor(fn -> 
  Process.sleep(1000)
  IO.puts("Processo monitorado terminando abruptamente")
  exit(:error)
end)

Process.sleep(2000)
IO.puts("Este processo continuará executando mesmo após o outro terminar")

Process.sleep(1000)

# Exemplo 3: Comunicação entre processos usando mensagens
IO.puts("\n3. Comunicação entre processos:")
receptor_pid = spawn(ConcorrenciaExemplo, :receptor, ["Receptor1"])

send(receptor_pid, {:mensagem, "Olá do processo principal!"})
send(receptor_pid, {:mensagem, "Como vai?"})
send(receptor_pid, :fim)

Process.sleep(1000)

# Exemplo 4: Usando Task para concorrência mais simples
IO.puts("\n4. Usando Task para concorrência:")
tasks = for n <- 1..3 do
  Task.async(fn -> 
    Process.sleep(:rand.uniform(2000))
    IO.puts("Task #{n} concluída")
    n * n
  end)
end

resultados = Task.await_many(tasks)
IO.puts("Resultados das tasks: #{inspect resultados}")

IO.puts("\n=== Fim da demonstração ===")