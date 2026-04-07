import './styles/tevox-theme.css'
import { useContentGenerator } from './hooks/useContentGenerator'
import StatusIndicator from './components/StatusIndicator'
import ContentForm from './components/ContentForm'
import ContentPreview from './components/ContentPreview'
import ActionBar from './components/ActionBar'

export default function App() {
  const { status, content, error, generate, submitApproval } = useContentGenerator()

  return (
    <div style={{
      maxWidth: 900,
      margin: '0 auto',
      padding: '24px 16px',
      minHeight: '100vh',
    }}>
      {/* Header */}
      <header style={{ marginBottom: 32, borderBottom: '1px solid #3A3A3A', paddingBottom: 20 }}>
        <div style={{ display: 'flex', alignItems: 'center', justifyContent: 'space-between', flexWrap: 'wrap', gap: 12 }}>
          <div>
            <h1 style={{ fontFamily: 'var(--font-display)', fontWeight: 700, fontSize: '1.6rem', letterSpacing: '0.04em' }}>
              TEVOX
              <span style={{ color: 'var(--color-accent)' }}> //</span>
            </h1>
            <p style={{ fontFamily: 'var(--font-mono)', fontSize: '0.72rem', color: 'var(--color-text-muted)', marginTop: 2 }}>
              AI CONTENT GENERATOR
            </p>
          </div>
          <StatusIndicator status={status} />
        </div>
      </header>

      {/* Form */}
      {(status === 'idle' || status === 'generating') && (
        <section style={{ marginBottom: 32 }}>
          <ContentForm onSubmit={generate} disabled={status === 'generating'} />
        </section>
      )}

      {/* Error */}
      {error && (
        <div style={{
          backgroundColor: '#3A1A1A', border: '1px solid var(--color-accent)',
          borderRadius: 'var(--radius-card)', padding: '12px 16px',
          marginBottom: 24, fontFamily: 'var(--font-mono)', fontSize: '0.8rem',
          color: '#FF6B6B',
        }}>
          Error: {error}
        </div>
      )}

      {/* Preview */}
      {(status === 'ready' || status === 'approved') && content && (
        <section style={{ display: 'flex', flexDirection: 'column', gap: 24 }}>
          <ContentPreview content={content} />

          {status === 'ready' && (
            <ActionBar content={content} onAction={submitApproval} />
          )}

          {status === 'approved' && (
            <div style={{
              textAlign: 'center', padding: '20px',
              fontFamily: 'var(--font-heading)', fontSize: '1.1rem',
              color: '#27AE60',
            }}>
              Content approved and logged.
              <button
                onClick={() => window.location.reload()}
                style={{ display: 'block', margin: '16px auto 0', backgroundColor: 'var(--color-surface)', color: 'var(--color-text)', padding: '0 24px' }}
              >
                New Session
              </button>
            </div>
          )}
        </section>
      )}
    </div>
  )
}
