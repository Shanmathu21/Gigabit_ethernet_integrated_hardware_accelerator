import socket
import struct
import random
import time

# CONFIGURATION 
BOARD_IP = "192.168.1.10"
PORT = 7

# MODIFICATION: Use Jumbo Chunks
# 16380 Integers * 4 Bytes = 65520 Bytes (64KB) per transfer
INTS_PER_PACKET = 16380  
PACKETS_TO_SEND = 500*40  # Total of ~32MB data

def measure_jumbo_speed():
    try:
        print(f"Connecting to FPGA Accelerator at {BOARD_IP}...")
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        
        # Increase socket buffer to handle large chunks smoothly
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 65536)
        sock.setsockopt(socket.SOL_SOCKET, socket.SO_SNDBUF, 65536)
        
        sock.connect((BOARD_IP, PORT))
        print("Connected! Running Jumbo Chunk Speed Test...\n")

        # 1. Prepare Data (One 32KB chunk repeated)
        input_list = [random.randint(0, 1000) for _ in range(INTS_PER_PACKET)]
        payload = struct.pack(f'<{INTS_PER_PACKET}I', *input_list)
        
        total_data_bytes = len(payload) * PACKETS_TO_SEND
        
        print(f"Sending {PACKETS_TO_SEND} Jumbo Chunks ({total_data_bytes/1024/1024:.2f} MB)...")

        # 2. Start Timer
        start_time = time.perf_counter()

        for i in range(PACKETS_TO_SEND):
            # Send 32KB at once
            sock.sendall(payload)
            
            # Receive 32KB back
            received = b''
            while len(received) < len(payload):
                chunk = sock.recv(len(payload) - len(received))
                if not chunk: break
                received += chunk
                
        # 3. Stop Timer
        end_time = time.perf_counter()
        
        # 4. Calculate Speed
        duration = end_time - start_time
        mbps = (total_data_bytes * 8) / (duration * 1_000_000) * 2 # Megabits per second

        print(f"\n--- RESULTS ---")
        print(f"Chunk Size:     {len(payload) / 1024:.0f} KB")
        print(f"Throughput:     {mbps:.2f} Mbps")
        print(f"Time Taken:     {duration:.4f} s")
        
        # 5. Verify Logic (Check the last chunk)
        output_list = struct.unpack(f'<{INTS_PER_PACKET}I', received)
        
        errors = 0
        # Check first 5 numbers just to be sure
        for i in range(5):
            if output_list[i] != input_list[i] + 5:
                errors += 1
                print(f"Error at index {i}: Input {input_list[i]}, Got {output_list[i]}")
        
        if errors == 0:
            print("Logic Check:    [PASS] (FPGA added +5 correctly)")
        else:
            print(f"Logic Check:    [FAIL] ({errors} errors found)")

        sock.close()

    except Exception as e:
        print(f"Error: {e}")

if __name__ == "__main__":
    measure_jumbo_speed()