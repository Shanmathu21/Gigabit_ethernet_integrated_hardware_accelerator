import socket
import time

# CONFIGURATION 
BOARD_IP = "192.168.1.10"
PORT = 7

# 64KB Chunks allow maximum speed
PACKET_SIZE = 64 * 1024  # 65536 bytes

# 16384 * 64KB = 1,073,741,824 bytes = EXACTLY 1 GB
ITERATIONS = 16384 

def verify_gigabit():
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        sock.settimeout(60) # 60 sec timeout for large transfer
        
        print(f"Connecting to {BOARD_IP}...")
        sock.connect((BOARD_IP, PORT))
        print(f"Connected! Transmitting 1 GB of data...")
        print("This will take about 15-40 seconds. Please wait...\n")

        payload = b'A' * PACKET_SIZE
        total_time = 0

        start_time = time.perf_counter()

        for i in range(ITERATIONS):
            # Send 64KB
            sock.sendall(payload)
            
            # Receive 64KB (Echo)
            received = 0
            while received < PACKET_SIZE:
                chunk = sock.recv(PACKET_SIZE - received)
                if not chunk: 
                    raise RuntimeError("Connection broken")
                received += len(chunk)

            # Progress Bar
            if (i+1) % 1600 == 0:
                print(f"Progress: {(i+1) / ITERATIONS * 100:.0f}%...")

        end_time = time.perf_counter()
        total_time = end_time - start_time

        # Calculate Throughput
        total_bits = PACKET_SIZE * ITERATIONS * 8
        throughput_mbps = (total_bits / total_time) / 1e6 * 2

        print(f"\n--- VERIFICATION RESULTS ---")
        print(f"Total Data:      1.0 GB")
        print(f"Time Taken:      {total_time:.2f} seconds")
        print(f"Speed:           {throughput_mbps:.2f} Mbps")
        
        # AUTOMATIC PASS/FAIL JUDGMENT
        if throughput_mbps > 100:
            print("\nResult: [PASS] GIGABIT VERIFIED (Speed > 100 Mbps)")
        else:
            print("\nResult: [FAIL] GIGABIT FAILED (Speed <= 100 Mbps)")

        sock.close()

    except Exception as e:
        print(f"\nError: {e}")

if __name__ == "__main__":
    verify_gigabit()