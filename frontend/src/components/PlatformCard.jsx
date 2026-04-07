const PLATFORM_META = {
  tiktok:    { label: 'TikTok',    icon: '🎵', color: '#69C9D0' },
  facebook:  { label: 'Facebook',  icon: '📘', color: '#1877F2' },
  line:      { label: 'LINE OA',   icon: '💬', color: '#06C755' },
  instagram: { label: 'Instagram', icon: '📸', color: '#E1306C' },
}

export default function PlatformCard({ platform, content }) {
  const meta = PLATFORM_META[platform]

  return (
    <div style={{
      backgroundColor: 'var(--color-surface)',
      borderRadius: 'var(--radius-card)',
      padding: 20,
      display: 'flex',
      flexDirection: 'column',
      gap: 12,
      border: '1px solid #3A3A3A',
    }}>
      <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
        <span style={{ fontSize: '1.1rem' }}>{meta.icon}</span>
        <span style={{
          fontFamily: 'var(--font-heading)',
          fontWeight: 700,
          fontSize: '0.85rem',
          color: meta.color,
          letterSpacing: '0.08em',
        }}>
          {meta.label.toUpperCase()}
        </span>
      </div>

      <p style={{
        fontFamily: 'var(--font-body)',
        fontSize: '0.9rem',
        lineHeight: 1.65,
        color: 'var(--color-text)',
        whiteSpace: 'pre-wrap',
        flex: 1,
      }}>
        {content}
      </p>
    </div>
  )
}
