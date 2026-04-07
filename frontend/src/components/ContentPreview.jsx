import PlatformCard from './PlatformCard'

const PLATFORMS = ['tiktok', 'facebook', 'line', 'instagram']

export default function ContentPreview({ content }) {
  if (!content) return null

  return (
    <div>
      {content.compliance_score !== undefined && (
        <div style={{
          display: 'flex', alignItems: 'center', gap: 12, marginBottom: 20,
          padding: '10px 16px',
          backgroundColor: 'var(--color-surface)',
          borderRadius: 'var(--radius-card)',
          border: `1px solid ${content.compliance_score >= 80 ? '#27AE60' : '#F5A623'}`,
        }}>
          <span style={{ fontFamily: 'var(--font-mono)', fontSize: '0.8rem', color: 'var(--color-text-muted)' }}>
            COMPLIANCE
          </span>
          <span style={{
            fontFamily: 'var(--font-mono)', fontWeight: 700, fontSize: '1rem',
            color: content.compliance_score >= 80 ? '#27AE60' : '#F5A623',
          }}>
            {content.compliance_score}/100
          </span>
          {content.flagged_issues?.length > 0 && (
            <span style={{ fontSize: '0.8rem', color: '#F5A623' }}>
              ⚠ {content.flagged_issues.join(', ')}
            </span>
          )}
        </div>
      )}

      <div style={{
        display: 'grid',
        gridTemplateColumns: 'repeat(auto-fit, minmax(280px, 1fr))',
        gap: 16,
      }}>
        {PLATFORMS.map(p => (
          <PlatformCard key={p} platform={p} content={content[p]} />
        ))}
      </div>
    </div>
  )
}
