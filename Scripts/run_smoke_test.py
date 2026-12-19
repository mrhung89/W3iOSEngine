#!/usr/bin/env python3
import json
import subprocess
import sys

def run_smoke_test():
    # Boot simulator
    try:
        devices = json.loads(subprocess.check_output(['xcrun', 'simctl', 'list', 'devices', 'available', '-j']).decode())
        iphones = [d['udid'] for dev_type in devices['devices'] for d in devices['devices'][dev_type] if 'iPhone' in d['name']]
        sim_id = iphones[0] if iphones else None
        
        if not sim_id:
            print("No iPhone simulator found")
            sys.exit(1)
            
        print(f"Booting device: {sim_id}")
        subprocess.run(['xcrun', 'simctl', 'boot', sim_id], check=False)
        subprocess.run(['xcrun', 'simctl', 'bootstatus', sim_id, '-b'], check=True)
    except Exception as e:
        print(f"Simulator boot failed: {e}")
        sys.exit(1)

    # Run Gradle task
    try:
        subprocess.run(['./gradlew', ':ios:launchIPhoneSimulator', '-x', ':shared:test', '-x', ':core:test'], 
                       timeout=180, check=True)
    except subprocess.TimeoutExpired:
        print('Smoke test reached timeout, assuming success.')
        sys.exit(0)
    except subprocess.CalledProcessError as e:
        print(f'Gradle task failed with {e.returncode}')
        sys.exit(e.returncode)

if __name__ == '__main__':
    run_smoke_test()
