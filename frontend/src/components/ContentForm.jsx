import { useState, useEffect } from 'react'

const PRODUCTS_API = '/webhook/tevox-products'

export default function ContentForm({ onSubmit, disabled }) {
  const [products, setProducts] = useState([])
  const [productId, setProductId] = useState('')
  const [brief, setBrief] = useState('')

  useEffect(() => {
    fetch(PRODUCTS_API)
      .then(r => r.json())
      .then(data => {
        const list = Array.isArray(data) ? data : []
        setProducts(list)
        if (list.length > 0) setProductId(list[0].id)
      })
      .catch(() => {})
  }, [])

  function handleSubmit(e) {
    e.preventDefault()
    if (!productId || !brief.trim()) return
    onSubmit({ productId, brief })
  }

  return (
    <form onSubmit={handleSubmit} style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
      <div>
        <label style={{ display: 'block', marginBottom: 6, fontFamily: 'var(--font-heading)', fontSize: '0.9rem', color: 'var(--color-text-muted)' }}>
          PRODUCT
        </label>
        <select value={productId} onChange={e => setProductId(e.target.value)} disabled={disabled}>
          {products.length === 0 && <option value="">Loading products…</option>}
          {products.map(p => (
            <option key={p.id} value={p.id}>
              {p.sku} — {p.name}
            </option>
          ))}
        </select>
      </div>

      <div>
        <label style={{ display: 'block', marginBottom: 6, fontFamily: 'var(--font-heading)', fontSize: '0.9rem', color: 'var(--color-text-muted)' }}>
          CAMPAIGN BRIEF
        </label>
        <textarea
          value={brief}
          onChange={e => setBrief(e.target.value)}
          placeholder="Describe the campaign angle, target audience, or specific message…"
          rows={4}
          disabled={disabled}
          style={{ padding: '10px 12px', resize: 'vertical', lineHeight: 1.5 }}
        />
      </div>

      <button
        type="submit"
        disabled={disabled || !productId || !brief.trim()}
        style={{
          backgroundColor: disabled ? 'var(--color-surface)' : 'var(--color-accent)',
          color: 'var(--color-text)',
          padding: '0 24px',
        }}
        onMouseOver={e => { if (!disabled) e.target.style.backgroundColor = 'var(--color-hover)' }}
        onMouseOut={e => { if (!disabled) e.target.style.backgroundColor = 'var(--color-accent)' }}
      >
        {disabled ? 'Generating…' : 'Generate Content'}
      </button>
    </form>
  )
}
