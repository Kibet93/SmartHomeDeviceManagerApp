import { Home, Lightbulb, Power, PowerOff } from 'lucide-react'

export default function SystemSummary({ summary }) {
  const stats = [
    {
      label: 'Total Rooms',
      value: summary.total_rooms,
      icon: Home,
      color: 'text-blue-600',
      bgColor: 'bg-blue-100 dark:bg-blue-900/30'
    },
    {
      label: 'Total Devices',
      value: summary.total_devices,
      icon: Lightbulb,
      color: 'text-purple-600',
      bgColor: 'bg-purple-100 dark:bg-purple-900/30'
    },
    {
      label: 'Devices On',
      value: summary.devices_on,
      icon: Power,
      color: 'text-green-600',
      bgColor: 'bg-green-100 dark:bg-green-900/30'
    },
    {
      label: 'Devices Off',
      value: summary.devices_off,
      icon: PowerOff,
      color: 'text-gray-600',
      bgColor: 'bg-gray-100 dark:bg-gray-700'
    }
  ]

  return (
    <div className="mb-8 animate-fade-in">
      <h2 className="text-xl font-semibold mb-4">System Overview</h2>
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {stats.map((stat, index) => {
          const Icon = stat.icon
          return (
            <div
              key={index}
              className="card hover:scale-105 transition-transform duration-200"
            >
              <div className="flex items-center justify-between">
                <div>
                  <p className="text-sm text-gray-600 dark:text-gray-400 mb-1">
                    {stat.label}
                  </p>
                  <p className="text-3xl font-bold">{stat.value}</p>
                </div>
                <div className={`p-3 rounded-lg ${stat.bgColor}`}>
                  <Icon className={`w-6 h-6 ${stat.color}`} />
                </div>
              </div>
            </div>
          )
        })}
      </div>
    </div>
  )
}