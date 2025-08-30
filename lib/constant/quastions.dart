class Constant {
  static List<Map<String, dynamic>> getFormattedQuestions() {
    return [
      {
        "question": "What is a race condition?",
        "options": [
          "A condition where two or more processes access shared data concurrently",
          "A condition where a process waits indefinitely for a resource",
          "A condition where a process is terminated unexpectedly",
          "A condition where a process is starved of CPU time"
        ],
        "answer":
            "A condition where two or more processes access shared data concurrently"
      },
      {
        "question":
            "What are the three requirements for a solution to the critical-section problem?",
        "options": [
          "Mutual exclusion, progress, and bounded waiting",
          "Deadlock avoidance, starvation prevention, and mutual exclusion",
          "Progress, deadlock prevention, and bounded waiting",
          "Bounded waiting, starvation prevention, and mutual exclusion"
        ],
        "answer": "Mutual exclusion, progress, and bounded waiting"
      },
      {
        "question": "What is the purpose of the test-and-set instruction?",
        "options": [
          "To atomically test and modify the content of a word",
          "To swap the contents of two words atomically",
          "To increment a counter atomically",
          "To decrement a counter atomically"
        ],
        "answer": "To atomically test and modify the content of a word"
      },
      {
        "question": "What is the disadvantage of using spinlocks?",
        "options": [
          "They waste CPU cycles while waiting",
          "They cannot be used in multiprocessor systems",
          "They do not provide mutual exclusion",
          "They are slower than mutex locks"
        ],
        "answer": "They waste CPU cycles while waiting"
      },
      {
        "question": "What is the role of the wait() operation in semaphores?",
        "options": [
          "To decrement the semaphore value",
          "To increment the semaphore value",
          "To lock a mutex",
          "To unlock a mutex"
        ],
        "answer": "To decrement the semaphore value"
      },
      {
        "question": "What is the role of the signal() operation in semaphores?",
        "options": [
          "To increment the semaphore value",
          "To decrement the semaphore value",
          "To lock a mutex",
          "To unlock a mutex"
        ],
        "answer": "To increment the semaphore value"
      },
      {
        "question": "What is the bounded-buffer problem?",
        "options": [
          "A synchronization problem where a producer and consumer share a fixed-size buffer",
          "A problem where processes compete for CPU time",
          "A problem where processes wait indefinitely for resources",
          "A problem where processes are starved of CPU time"
        ],
        "answer":
            "A synchronization problem where a producer and consumer share a fixed-size buffer"
      },
      {
        "question": "What is the dining-philosophers problem?",
        "options": [
          "A synchronization problem where philosophers compete for forks",
          "A problem where processes compete for CPU time",
          "A problem where processes wait indefinitely for resources",
          "A problem where processes are starved of CPU time"
        ],
        "answer":
            "A synchronization problem where philosophers compete for forks"
      },
      {
        "question": "What is the readers-writers problem?",
        "options": [
          "A synchronization problem where readers and writers access shared data",
          "A problem where processes compete for CPU time",
          "A problem where processes wait indefinitely for resources",
          "A problem where processes are starved of CPU time"
        ],
        "answer":
            "A synchronization problem where readers and writers access shared data"
      },
      {
        "question":
            "What is the role of the entry section in the critical-section problem?",
        "options": [
          "To request permission to enter the critical section",
          "To release resources after exiting the critical section",
          "To execute the critical section code",
          "To handle errors in the critical section"
        ],
        "answer": "To request permission to enter the critical section"
      },
      {
        "question":
            "What is the role of the exit section in the critical-section problem?",
        "options": [
          "To release resources after exiting the critical section",
          "To request permission to enter the critical section",
          "To execute the critical section code",
          "To handle errors in the critical section"
        ],
        "answer": "To release resources after exiting the critical section"
      },
      {
        "question":
            "What is the role of the remainder section in the critical-section problem?",
        "options": [
          "To execute non-critical code",
          "To request permission to enter the critical section",
          "To release resources after exiting the critical section",
          "To handle errors in the critical section"
        ],
        "answer": "To execute non-critical code"
      },
      {
        "question":
            "What is the role of the turn variable in Peterson's solution?",
        "options": [
          "To indicate whose turn it is to enter the critical section",
          "To indicate whether a process is ready to enter the critical section",
          "To indicate whether a process is in the critical section",
          "To indicate whether a process has exited the critical section"
        ],
        "answer": "To indicate whose turn it is to enter the critical section"
      },
      {
        "question":
            "What is the role of the flag array in Peterson's solution?",
        "options": [
          "To indicate whether a process is ready to enter the critical section",
          "To indicate whose turn it is to enter the critical section",
          "To indicate whether a process is in the critical section",
          "To indicate whether a process has exited the critical section"
        ],
        "answer":
            "To indicate whether a process is ready to enter the critical section"
      },
      {
        "question":
            "What is the role of the memory barrier in modern architectures?",
        "options": [
          "To prevent instruction reordering",
          "To speed up memory access",
          "To allocate memory to processes",
          "To detect memory fragmentation"
        ],
        "answer": "To prevent instruction reordering"
      },
      {
        "question":
            "What is the role of the compare-and-swap (CAS) instruction?",
        "options": [
          "To atomically compare and swap the contents of two words",
          "To increment a counter atomically",
          "To decrement a counter atomically",
          "To lock a mutex"
        ],
        "answer": "To atomically compare and swap the contents of two words"
      },
      {
        "question": "What is the role of the mutex lock in synchronization?",
        "options": [
          "To provide mutual exclusion",
          "To provide progress",
          "To provide bounded waiting",
          "To provide deadlock avoidance"
        ],
        "answer": "To provide mutual exclusion"
      },
      {
        "question": "What is the role of the semaphore in synchronization?",
        "options": [
          "To control access to shared resources",
          "To provide mutual exclusion",
          "To provide progress",
          "To provide bounded waiting"
        ],
        "answer": "To control access to shared resources"
      },
      {
        "question":
            "What is the role of the bounded-waiting requirement in the critical-section problem?",
        "options": [
          "To ensure that no process waits indefinitely to enter the critical section",
          "To ensure that no process is starved of CPU time",
          "To ensure that no process is terminated unexpectedly",
          "To ensure that no process is deadlocked"
        ],
        "answer":
            "To ensure that no process waits indefinitely to enter the critical section"
      },
      {
        "question":
            "What is the role of the progress requirement in the critical-section problem?",
        "options": [
          "To ensure that some process is always making progress",
          "To ensure that no process is starved of CPU time",
          "To ensure that no process is terminated unexpectedly",
          "To ensure that no process is deadlocked"
        ],
        "answer": "To ensure that some process is always making progress"
      },
      {
        "question": "What is a deadlock?",
        "options": [
          "A situation where two or more processes are waiting indefinitely for an event",
          "A situation where a process is terminated unexpectedly",
          "A situation where a process is starved of CPU time",
          "A situation where a process is waiting for I/O"
        ],
        "answer":
            "A situation where two or more processes are waiting indefinitely for an event"
      },
      {
        "question":
            "What are the four necessary conditions for deadlock to occur?",
        "options": [
          "Mutual exclusion, hold and wait, no preemption, and circular wait",
          "Mutual exclusion, progress, bounded waiting, and circular wait",
          "Hold and wait, no preemption, progress, and bounded waiting",
          "No preemption, circular wait, progress, and mutual exclusion"
        ],
        "answer":
            "Mutual exclusion, hold and wait, no preemption, and circular wait"
      },
      {
        "question":
            "What is the role of the resource-allocation graph in deadlock detection?",
        "options": [
          "To detect cycles that indicate deadlock",
          "To allocate resources to processes",
          "To prevent deadlock by invalidating the circular-wait condition",
          "To recover from deadlock by terminating processes"
        ],
        "answer": "To detect cycles that indicate deadlock"
      },
      {
        "question": "What is the Banker's algorithm used for?",
        "options": [
          "To ensure that the system remains in a safe state",
          "To detect deadlock in the system",
          "To recover from deadlock by terminating processes",
          "To prevent deadlock by invalidating the hold-and-wait condition"
        ],
        "answer": "To ensure that the system remains in a safe state"
      },
      {
        "question":
            "What is the difference between deadlock prevention and deadlock avoidance?",
        "options": [
          "Prevention ensures that deadlock cannot occur, while avoidance ensures that the system remains in a safe state",
          "Prevention detects deadlock, while avoidance recovers from deadlock",
          "Prevention recovers from deadlock, while avoidance detects deadlock",
          "Prevention ensures that the system remains in a safe state, while avoidance ensures that deadlock cannot occur"
        ],
        "answer":
            "Prevention ensures that deadlock cannot occur, while avoidance ensures that the system remains in a safe state"
      },
      {
        "question": "What is contiguous memory allocation?",
        "options": [
          "A memory allocation method where each process is contained in a single contiguous section of memory",
          "A memory allocation method where processes are allocated non-contiguous sections of memory",
          "A memory allocation method where processes share the same memory space",
          "A memory allocation method where processes are allocated memory dynamically"
        ],
        "answer":
            "A memory allocation method where each process is contained in a single contiguous section of memory"
      },
      {
        "question": "What is the first-fit algorithm in memory allocation?",
        "options": [
          "Allocate the first hole that is big enough",
          "Allocate the smallest hole that is big enough",
          "Allocate the largest hole available",
          "Allocate memory randomly"
        ],
        "answer": "Allocate the first hole that is big enough"
      },
      {
        "question": "What is external fragmentation?",
        "options": [
          "A situation where memory is divided into small non-contiguous holes",
          "A situation where memory is wasted within allocated partitions",
          "A situation where memory is allocated in fixed-size partitions",
          "A situation where memory is allocated dynamically"
        ],
        "answer":
            "A situation where memory is divided into small non-contiguous holes"
      },
      {
        "question":
            "What is the role of the memory-management unit (MMU) in address translation?",
        "options": [
          "To translate logical addresses to physical addresses",
          "To allocate memory to processes",
          "To detect memory fragmentation",
          "To manage the page table"
        ],
        "answer": "To translate logical addresses to physical addresses"
      },
      {
        "question":
            "What is the role of the translation look-aside buffer (TLB) in paging?",
        "options": [
          "To speed up address translation by caching page table entries",
          "To allocate memory to processes",
          "To detect memory fragmentation",
          "To manage the page table"
        ],
        "answer":
            "To speed up address translation by caching page table entries"
      }
    ];
  }

  static List<Map<String, dynamic>> formatQuestionList(List<Map<String, dynamic>> questions) {
    if (questions.isEmpty) return getFormattedQuestions();
    return questions;
  }
}
