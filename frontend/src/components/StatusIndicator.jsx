const labels = {
  idle:       { text: 'Ready',      color: 'var(--color-text-muted)' },
  generating: { text: 'Generating…', color: '#F5A623' },
  ready:      { text: 'Review',     color: 'var(--color-accent)' },
  approved:   { text: 'Approved',   color: '#27AE60' },
}

export default function StatusIndicator({ status }) {
  const { text, color } = labels[status] ?? labels.idle

  return (
    <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
      <span style={{
        width: 10, height: 10, borderRadius: '50%',
        backgroundColor: color, display: 'inline-block',
        animation: status === 'generating' ? 'pulse 1s infinite' : 'none',
      }} />
      <span style={{ color, fontFamily: 'var(--font-mono)', fontSize: '0.8rem' }}>{text}</span>
      <style>{`@keyframes pulse { 0%,100%{opacity:1} 50%{opacity:0.3} }`}</style>
    </div>
  )
}
