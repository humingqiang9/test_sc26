# Crystal class for managing a queue
class Crystal
  def initialize
    @queue = [] of Int32 | String | Float64 # Can store different types
  end

  # Add an element to the back of the queue
  def enqueue(element)
    @queue << element
  end

  # Remove and return the front element of the queue
  def dequeue
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.shift
    end
  end

  # Return the front element without removing it
  def front
    if @queue.empty?
      raise "Queue is empty"
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty?
    @queue.empty?
  end

  # Return the size of the queue
  def size
    @queue.size
  end

  # Display the current queue
  def display
    puts "Queue: #{@queue}"
  end
end

# Example usage
queue_manager = Crystal.new

# Adding elements to the queue
queue_manager.enqueue(10)
queue_manager.enqueue(20)
queue_manager.enqueue("Hello")
queue_manager.enqueue(3.14)

# Display the queue
queue_manager.display

# Dequeue an element
puts "Dequeued: #{queue_manager.dequeue}"

# Display the updated queue
queue_manager.display

# Check the front element
puts "Front element: #{queue_manager.front}"

# Check the size of the queue
puts "Queue size: #{queue_manager.size}"