import { useState } from 'react'
import { X } from 'lucide-react'

export default function AddDeviceModal({ rooms, onClose, onAdd }) {
  const [formData, setFormData] = useState({
    room_name: rooms[0]?.name || '',
    device_type: 'light',
    device_name: '',
    device_id: ''
  })

  const handleSubmit = (e) => {
    e.preventDefault()
    
    if (!formData.device_name || !formData.device_id) {
      alert('Please fill in all fields')
      return
    }
    
    onAdd(formData)
  }

  const handleChange = (e) => {
    setFormData({
      ...formData,
      [e.target.name]: e.target.value
    })
  }

  return (
    <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50 animate-fade-in">
      <div className="card max-w-md w-full mx-4 animate-slide-up">
        <div className="flex items-center justify-between mb-6">
          <h2 className="text-2xl font-bold">Add New Device</h2>
          <button
            onClick={onClose}
            className="text-gray-500 hover:text-gray-700 dark:hover:text-gray-300"
          >
            <X className="w-6 h-6" />
          </button>
        </div>

        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label className="block text-sm font-medium mb-2">
              Device Name
            </label>
            <input
              type="text"
              name="device_name"
              value={formData.device_name}
              onChange={handleChange}
              placeholder="e.g., Living Room Light"
              className="w-full px-4 py-2 rounded-lg border border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 focus:ring-2 focus:ring-primary-500 focus:border-transparent"
              required
            />
          </div>

          <div>
            <label className="block text-sm font-medium mb-2">
              Device ID
            </label>
            <input
              type="text"
              name="device_id"
              value={formData.device_id}
              onChange={handleChange}
              placeholder="e.g., light_001"
              className="w-full px-4 py-2 rounded-lg border border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 focus:ring-2 focus:ring-primary-500 focus:border-transparent"
              required
            />
          </div>

          <div>
            <label className="block text-sm font-medium mb-2">
              Device Type
            </label>
            <select
              name="device_type"
              value={formData.device_type}
              onChange={handleChange}
              className="w-full px-4 py-2 rounded-lg border border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 focus:ring-2 focus:ring-primary-500 focus:border-transparent"
            >
              <option value="light">Light</option>
              <option value="thermostat">Thermostat</option>
            </select>
          </div>

          <div>
            <label className="block text-sm font-medium mb-2">
              Room
            </label>
            <select
              name="room_name"
              value={formData.room_name}
              onChange={handleChange}
              className="w-full px-4 py-2 rounded-lg border border-gray-300 dark:border-gray-600 bg-white dark:bg-gray-700 focus:ring-2 focus:ring-primary-500 focus:border-transparent"
            >
              {rooms.map(room => (
                <option key={room.id} value={room.name}>
                  {room.name}
                </option>
              ))}
            </select>
          </div>

          <div className="flex space-x-3 pt-4">
            <button
              type="button"
              onClick={onClose}
              className="btn-secondary flex-1"
            >
              Cancel
            </button>
            <button
              type="submit"
              className="btn-primary flex-1"
            >
              Add Device
            </button>
          </div>
        </form>
      </div>
    </div>
  )
}