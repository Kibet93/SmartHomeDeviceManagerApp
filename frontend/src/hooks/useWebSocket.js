import { useEffect, useState, useRef } from 'react'

export function useWebSocket(url) {
  const [lastMessage, setLastMessage] = useState(null)
  const [readyState, setReadyState] = useState('CONNECTING')
  const ws = useRef(null)

  useEffect(() => {
    try {
      ws.current = new WebSocket(url)

      ws.current.onopen = () => {
        console.log('WebSocket connected')
        setReadyState('OPEN')
      }

      ws.current.onmessage = (event) => {
        setLastMessage(event)
      }

      ws.current.onerror = (error) => {
        console.error('WebSocket error:', error)
        setReadyState('ERROR')
      }

      ws.current.onclose = () => {
        console.log('WebSocket disconnected')
        setReadyState('CLOSED')
        
        // Reconnect after 3 seconds
        setTimeout(() => {
          console.log('Attempting to reconnect...')
          setReadyState('CONNECTING')
        }, 3000)
      }

      return () => {
        if (ws.current) {
          ws.current.close()
        }
      }
    } catch (error) {
      console.error('WebSocket connection error:', error)
      setReadyState('ERROR')
    }
  }, [url])

  return { lastMessage, readyState }
}