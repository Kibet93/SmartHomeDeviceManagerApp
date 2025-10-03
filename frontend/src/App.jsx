import { useState, useEffect } from 'react'
import { Moon, Sun, Home, Plus, RefreshCw } from 'lucide-react'
import axios from 'axios'
import Dashboard from './components/Dashboard'
import DeviceCard from './components/DeviceCard'
import AddDeviceModal from './components/AddDeviceModal'
import AddRoomModal from './components/AddRoomModal'
import SystemSummary from './components/SystemSummary'
import { useWebSocket } from './hooks/useWebSocket'

const API_BASE = 'http://localhost:8000/api'

function App() {
  const [darkMode, setDarkMode] = useState(false)
  const [initialized, setInitialized] = useState(false)
  const [loading, setLoading] = useState(false)
  const [rooms, setRooms] = useState([])
  const [devices, setDevices] = useState([])
  const [showAddDevice, setShowAddDevice] = useState(false)
  const [showAddRoom, setShowAddRoom] = useState(false)
  const [summary, setSummary] = useState(null)

  // WebSocket for real-time updates
  const { lastMessage } = useWebSocket('ws://localhost:8000/ws')

  // Handle WebSocket messages
  useEffect(() => {
    if (lastMessage) {
      const data = JSON.parse(lastMessage.data)
      
      switch (data.type) {
        case 'device_added':
          setDevices(prev => [...prev, data.data])
          break
        case 'device_updated':
          setDevices(prev => prev.map(d => d.id === data.data.id ? data.data : d))
          break
        case 'device_removed':
          setDevices(prev => prev.filter(d => d.id !== data.data.id))
          break
        case 'room_added':
          setRooms(prev => [...prev, data.data])
          break
        case 'home_initialized':
          setRooms(data.data.rooms)
          setInitialized(true)
          break
      }
    }
  }, [lastMessage])

  // Toggle dark mode
  useEffect(() => {
    if (darkMode) {
      document.documentElement.classList.add('dark')
    } else {
      document.documentElement.classList.remove('dark')
    }
  }, [darkMode])

  // Initialize home
  const initializeHome = async () => {
    setLoading(true)
    try {
      const response = await axios.post(`${API_BASE}/init`, {
        home_name: 'My Smart Home'
      })
      setRooms(response.data.rooms)
      setInitialized(true)
      await fetchData()
    } catch (error) {
      console.error('Error initializing home:', error)
      alert('Failed to initialize home')
    } finally {
      setLoading(false)
    }
  }

  // Fetch all data
  const fetchData = async () => {
    try {
      const [roomsRes, devicesRes, summaryRes] = await Promise.all([
        axios.get(`${API_BASE}/rooms`),
        axios.get(`${API_BASE}/devices`),
        axios.get(`${API_BASE}/summary`)
      ])
      
      setRooms(roomsRes.data.rooms)
      setDevices(devicesRes.data.devices)
      setSummary(summaryRes.data.summary)
    } catch (error) {
      console.error('Error fetching data:', error)
    }
  }

  // Add device
  const handleAddDevice = async (deviceData) => {
    try {
      const response = await axios.post(`${API_BASE}/devices`, deviceData)
      setDevices(prev => [...prev, response.data.device])
      setShowAddDevice(false)
      await fetchData()
    } catch (error) {
      console.error('Error adding device:', error)
      alert('Failed to add device')
    }
  }

  // Add room
  const handleAddRoom = async (roomData) => {
    try {
      const response = await axios.post(`${API_BASE}/rooms`, roomData)
      setRooms(prev => [...prev, response.data.room])
      setShowAddRoom(false)
    } catch (error) {
      console.error('Error adding room:', error)
      alert('Failed to add room')
    }
  }

  // Control device
  const handleControlDevice = async (deviceId, action, value = null) => {
    try {
      const response = await axios.post(`${API_BASE}/devices/control`, {
        device_id: deviceId,
        action,
        value
      })
      setDevices(prev => prev.map(d => d.id === deviceId ? response.data.device : d))
      await fetchData()
    } catch (error) {
      console.error('Error controlling device:', error)
      alert('Failed to control device')
    }
  }

  // Remove device
  const handleRemoveDevice = async (deviceId) => {
    if (!confirm('Are you sure you want to remove this device?')) return
    
    try {
      await axios.delete(`${API_BASE}/devices/${deviceId}`)
      setDevices(prev => prev.filter(d => d.id !== deviceId))
      await fetchData()
    } catch (error) {
      console.error('Error removing device:', error)
      alert('Failed to remove device')
    }
  }

  // Refresh data
  const handleRefresh = async () => {
    setLoading(true)
    await fetchData()
    setLoading(false)
  }

  // Initial load
  useEffect(() => {
    fetchData()
  }, [])

  if (!initialized) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-primary-500 to-primary-700">
        <div className="card max-w-md w-full text-center animate-fade-in">
          <Home className="w-20 h-20 mx-auto mb-6 text-primary-600" />
          <h1 className="text-3xl font-bold mb-4">Smart Home Device Manager</h1>
          <p className="text-gray-600 dark:text-gray-400 mb-8">
            Welcome! Let's set up your smart home system.
          </p>
          <button
            onClick={initializeHome}
            disabled={loading}
            className="btn-primary w-full text-lg py-3"
          >
            {loading ? 'Initializing...' : 'Initialize Smart Home'}
          </button>
        </div>
      </div>
    )
  }

  return (
    <div className="min-h-screen">
      {/* Header */}
      <header className="bg-white dark:bg-gray-800 shadow-md sticky top-0 z-50">
        <div className="container mx-auto px-4 py-4">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-3">
              <Home className="w-8 h-8 text-primary-600" />
              <div>
                <h1 className="text-2xl font-bold">Smart Home Manager</h1>
                <p className="text-sm text-gray-600 dark:text-gray-400">
                  {summary?.home_name || 'My Smart Home'}
                </p>
              </div>
            </div>
            
            <div className="flex items-center space-x-3">
              <button
                onClick={handleRefresh}
                disabled={loading}
                className="btn-secondary"
              >
                <RefreshCw className={`w-5 h-5 ${loading ? 'animate-spin' : ''}`} />
              </button>
              
              <button
                onClick={() => setDarkMode(!darkMode)}
                className="btn-secondary"
              >
                {darkMode ? <Sun className="w-5 h-5" /> : <Moon className="w-5 h-5" />}
              </button>
              
              <button
                onClick={() => setShowAddRoom(true)}
                className="btn-secondary"
              >
                <Plus className="w-5 h-5 mr-2" />
                Add Room
              </button>
              
              <button
                onClick={() => setShowAddDevice(true)}
                className="btn-primary"
              >
                <Plus className="w-5 h-5 mr-2" />
                Add Device
              </button>
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="container mx-auto px-4 py-8">
        {/* System Summary */}
        {summary && <SystemSummary summary={summary} />}

        {/* Dashboard */}
        <Dashboard
          rooms={rooms}
          devices={devices}
          onControlDevice={handleControlDevice}
          onRemoveDevice={handleRemoveDevice}
        />
      </main>

      {/* Modals */}
      {showAddDevice && (
        <AddDeviceModal
          rooms={rooms}
          onClose={() => setShowAddDevice(false)}
          onAdd={handleAddDevice}
        />
      )}

      {showAddRoom && (
        <AddRoomModal
          onClose={() => setShowAddRoom(false)}
          onAdd={handleAddRoom}
        />
      )}
    </div>
  )
}

export default App