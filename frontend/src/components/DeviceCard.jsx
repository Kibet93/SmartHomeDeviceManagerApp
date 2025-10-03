import { useState } from 'react'
import { 
  Lightbulb, 
  Thermometer, 
  Power, 
  Trash2, 
  Sun, 
  Droplet 
} from 'lucide-react'

export default function DeviceCard({ device, onControl, onRemove }) {
  const [brightness, setBrightness] = useState(device.brightness || 0)
  const [temperature, setTemperature] = useState(device.temperature || 22)

  const isOn = device.status === 'on'

  const handleToggle = () => {
    onControl(device.id, isOn ? 'off' : 'on')
  }

  const handleBrightnessChange = (e) => {
    const value = parseInt(e.target.value)
    setBrightness(value)
    onControl(device.id, 'set_brightness', value)
  }

  const handleTemperatureChange = (e) => {
    const value = parseFloat(e.target.value)
    setTemperature(value)
    onControl(device.id, 'set_temp', value)
  }

  const getDeviceIcon = () => {
    switch (device.type) {
      case 'light':
        return <Lightbulb className={`w-8 h-8 ${isOn ? 'text-yellow-500' : 'text-gray-400'}`} />
      case 'thermostat':
        return <Thermometer className={`w-8 h-8 ${isOn ? 'text-red-500' : 'text-gray-400'}`} />
      default:
        return <Power className="w-8 h-8 text-gray-400" />
    }
  }

  return (
    <div className={`card relative overflow-hidden transition-all duration-300 ${
      isOn ? 'ring-2 ring-primary-500' : ''
    }`}>
      {/* Status indicator */}
      <div className={`absolute top-0 right-0 w-3 h-3 rounded-full m-4 ${
        isOn ? 'bg-green-500 animate-pulse-slow' : 'bg-gray-400'
      }`} />

      {/* Header */}
      <div className="flex items-start justify-between mb-4">
        <div className="flex items-center space-x-3">
          {getDeviceIcon()}
          <div>
            <h3 className="font-semibold text-lg">{device.name}</h3>
            <p className="text-sm text-gray-500 dark:text-gray-400 capitalize">
              {device.type}
            </p>
          </div>
        </div>
      </div>

      {/* Controls */}
      <div className="space-y-4">
        {/* Power Toggle */}
        <button
          onClick={handleToggle}
          className={`w-full py-3 rounded-lg font-medium transition-all duration-200 ${
            isOn
              ? 'bg-primary-600 hover:bg-primary-700 text-white'
              : 'bg-gray-200 hover:bg-gray-300 dark:bg-gray-700 dark:hover:bg-gray-600'
          }`}
        >
          <Power className="w-5 h-5 inline mr-2" />
          {isOn ? 'Turn Off' : 'Turn On'}
        </button>

        {/* Light Controls */}
        {device.type === 'light' && (
          <div className="space-y-3">
            <div className="flex items-center justify-between">
              <label className="text-sm font-medium flex items-center">
                <Sun className="w-4 h-4 mr-2" />
                Brightness
              </label>
              <span className="text-sm font-semibold">{brightness}%</span>
            </div>
            <input
              type="range"
              min="0"
              max="100"
              value={brightness}
              onChange={handleBrightnessChange}
              disabled={!isOn}
              className="w-full h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer dark:bg-gray-700 accent-primary-600 disabled:opacity-50"
            />
            
            {device.color && (
              <div className="flex items-center justify-between">
                <label className="text-sm font-medium flex items-center">
                  <Droplet className="w-4 h-4 mr-2" />
                  Color
                </label>
                <span className="text-sm font-semibold capitalize">{device.color}</span>
              </div>
            )}
          </div>
        )}

        {/* Thermostat Controls */}
        {device.type === 'thermostat' && (
          <div className="space-y-3">
            <div className="flex items-center justify-between">
              <label className="text-sm font-medium flex items-center">
                <Thermometer className="w-4 h-4 mr-2" />
                Temperature
              </label>
              <span className="text-sm font-semibold">{temperature}°C</span>
            </div>
            <input
              type="range"
              min="16"
              max="30"
              step="0.5"
              value={temperature}
              onChange={handleTemperatureChange}
              disabled={!isOn}
              className="w-full h-2 bg-gray-200 rounded-lg appearance-none cursor-pointer dark:bg-gray-700 accent-red-600 disabled:opacity-50"
            />
            
            {device.mode && (
              <div className="flex items-center justify-between">
                <label className="text-sm font-medium">Mode</label>
                <span className="text-sm font-semibold capitalize">{device.mode}</span>
              </div>
            )}
          </div>
        )}

        {/* Device Info */}
        <div className="pt-3 border-t border-gray-200 dark:border-gray-700">
          <div className="flex items-center justify-between text-xs text-gray-500 dark:text-gray-400">
            <span>ID: {device.id}</span>
            <button
              onClick={() => onRemove(device.id)}
              className="text-red-500 hover:text-red-700 transition-colors"
              title="Remove device"
            >
              <Trash2 className="w-4 h-4" />
            </button>
          </div>
        </div>
      </div>
    </div>
  )
}