import { useState } from 'react'
import { v4 as uuidv4 } from 'uuid'

const BASE_URL = ''

export function useContentGenerator() {
  const [status, setStatus] = useState('idle') // idle | generating | ready | approved
  const [content, setContent] = useState(null)
  const [sessionId] = useState(() => uuidv4())
  const [error, setError] = useState(null)

  async function generate({ productId, brief }) {
    setStatus('generating')
    setError(null)
    setContent(null)

    try {
      const res = await fetch(`${BASE_URL}/webhook/tevox-generate`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ product_id: productId.trim(), brief: brief.trim(), session_id: sessionId }),
      })

      if (!res.ok) throw new Error(`Server error: ${res.status}`)

      const data = await res.json()
      setContent(data)
      setStatus('ready')
    } catch (err) {
      setError(err.message)
      setStatus('idle')
    }
  }

  async function submitApproval({ draftId, action, notes = '' }) {
    try {
      const res = await fetch(`${BASE_URL}/webhook/tevox-approve`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ draft_id: draftId, action, notes }),
      })

      if (!res.ok) throw new Error(`Server error: ${res.status}`)

      if (action === 'approve') setStatus('approved')
      if (action === 'reject' || action === 'edit_and_resubmit') {
        setStatus('idle')
        setContent(null)
      }
    } catch (err) {
      setError(err.message)
    }
  }

  return { status, content, sessionId, error, generate, submitApproval }
}
