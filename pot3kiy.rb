require 'thread'

mutex = Mutex.new
file_path = "shared_log.txt"

# Потік 1: Пише про яблука
t1 = Thread.new do
  5.times do
        mutex.synchronize do
      # Все, що написано тут, захищено від конфліктів.
      # Тільки один потік може виконувати цей шмат коду одночасно.      
      File.open(file_path, 'a') { |f| f.puts "Потік 1: Я пишу про ЯБЛУКА" }
    end
    sleep(0.1)
  end
end

# Потік 2: Пише про машини
t2 = Thread.new do
  5.times do
    mutex.synchronize do
      File.open(file_path, 'a') { |f| f.puts "Потік 2: Я пишу про МАШИНИ" }
    end
    sleep(0.1)
  end
end

# Потік 3: Пише про погоду
t3 = Thread.new do
  5.times do
    mutex.synchronize do
      File.open(file_path, 'a') { |f| f.puts "Потік 3: Я пишу про ПОГОДУ" }
    end
    sleep(0.1)
  end
end

# Чекаємо завершення всіх трьох
t1.join
t2.join
t3.join