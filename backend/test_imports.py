"""Test if all required packages are installed"""
import sys

print("Testing imports...")
print(f"Python version: {sys.version}")

try:
    import fastapi
    print(f"✅ FastAPI {fastapi.__version__}")
except ImportError as e:
    print(f"❌ FastAPI not installed: {e}")
    sys.exit(1)

try:
    import uvicorn
    print(f"✅ Uvicorn installed")
except ImportError as e:
    print(f"❌ Uvicorn not installed: {e}")
    sys.exit(1)

try:
    import pydantic
    print(f"✅ Pydantic {pydantic.__version__}")
except ImportError as e:
    print(f"❌ Pydantic not installed: {e}")
    sys.exit(1)

try:
    import websockets
    print(f"✅ Websockets {websockets.__version__}")
except ImportError as e:
    print(f"❌ Websockets not installed: {e}")
    sys.exit(1)

print("\n✅ All dependencies are installed!")
print("You can now run: python api.py")