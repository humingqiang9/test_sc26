defmodule ConcurrentExample do
  @moduledoc """
  Exemplo de concorrência em Elixir usando processos.
  """

  def start do
    # Cria uma lista de tarefas para serem executadas concorrentemente
    tasks = 1..5

    # Executa as tarefas concorrentemente usando processos
    processes = 
      tasks
      |> Enum.map(fn n -> 
        Task.async(fn -> 
          process_task(n) 
        end)
      end)

    # Aguarda os resultados de todas as tarefas
    results = 
      processes
      |> Enum.map(&Task.await/1)

    IO.puts("Resultados finais: #{inspect(results)}")
  end

  defp process_task(n) do
    # Simula um trabalho que leva algum tempo
    :timer.sleep(:rand.uniform(2000))
    
    result = n * n  # Exemplo de cálculo
    IO.puts("Processo #{n} concluído, resultado: #{result}")
    
    # Retorna o resultado
    {:ok, result}
  end

  def spawn_processes_example do
    IO.puts("Exemplo usando spawn diretamente:")
    
    # Exemplo usando spawn para criar processos diretamente
    parent = self()
    
    # Cria 3 processos filhos
    1..3
    |> Enum.each(fn n ->
      spawn(fn ->
        :timer.sleep(:rand.uniform(1000))
        send(parent, {:result, n, n * 2})
      end)
    end)
    
    # Recebe mensagens dos processos filhos
    receive_results(3, [])
  end

  defp receive_results(0, results), do: IO.puts("Resultados recebidos: #{inspect(Enum.reverse(results))}")
  defp receive_results(count, results) do
    receive do
      {:result, n, value} ->
        IO.puts("Recebido resultado do processo #{n}: #{value}")
        receive_results(count - 1, [value | results])
    after
      5000 -> 
        IO.puts("Timeout esperando por resultados")
    end
  end
end

# Executa os exemplos
IO.puts("=== Exemplo 1: Usando Task para concorrência ===")
ConcurrentExample.start()

IO.puts("\n=== Exemplo 2: Usando spawn para criar processos ===")
ConcurrentExample.spawn_processes_example()

# Exemplo adicional demonstrando links entre processos
IO.puts("\n=== Exemplo 3: Processos linkados ===")
parent = self()

spawn_link(fn ->
  :timer.sleep(1000)
  IO.puts("Processo filho terminando normalmente")
  send(parent, :child_finished)
end)

# O processo pai recebe a mensagem do processo filho
receive do
  :child_finished ->
    IO.puts("Processo filho terminou normalmente")
end

IO.puts("\nTodos os exemplos de concorrência foram executados com sucesso!")