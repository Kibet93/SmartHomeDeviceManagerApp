import DeviceCard from './DeviceCard'

export default function Dashboard({ rooms, devices, onControlDevice, onRemoveDevice }) {
  return (
    <div className="space-y-8 animate-fade-in">
      {rooms.map(room => {
        const roomDevices = devices.filter(d => d.room === room.name)
        
        return (
          <div key={room.id} className="animate-slide-up">
            <div className="flex items-center justify-between mb-4">
              <h2 className="text-2xl font-bold text-gray-900 dark:text-white">
                {room.name}
              </h2>
              <span className="text-sm text-gray-500 dark:text-gray-400">
                {roomDevices.length} {roomDevices.length === 1 ? 'device' : 'devices'}
              </span>
            </div>
            
            {roomDevices.length === 0 ? (
              <div className="card text-center py-12">
                <p className="text-gray-500 dark:text-gray-400">
                  No devices in this room yet. Add one to get started!
                </p>
              </div>
            ) : (
              <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                {roomDevices.map(device => (
                  <DeviceCard
                    key={device.id}
                    device={device}
                    onControl={onControlDevice}
                    onRemove={onRemoveDevice}
                  />
                ))}
              </div>
            )}
          </div>
        )
      })}
      
      {rooms.length === 0 && (
        <div className="card text-center py-12">
          <p className="text-gray-500 dark:text-gray-400">
            No rooms yet. Add a room to get started!
          </p>
        </div>
      )}
    </div>
  )
}