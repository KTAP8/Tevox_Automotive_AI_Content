export default function ActionBar({ content, onAction, disabled }) {
  if (!content) return null

  const draftId = content.draft_id

  return (
    <div style={{
      display: 'flex',
      gap: 12,
      flexWrap: 'wrap',
      paddingTop: 8,
    }}>
      <button
        onClick={() => onAction({ draftId, action: 'approve' })}
        disabled={disabled}
        style={{
          backgroundColor: '#27AE60',
          color: '#fff',
          padding: '0 28px',
          flex: '1 1 120px',
        }}
      >
        Approve
      </button>

      <button
        onClick={() => onAction({ draftId, action: 'edit_and_resubmit' })}
        disabled={disabled}
        style={{
          backgroundColor: 'var(--color-surface)',
          color: 'var(--color-text)',
          border: '1px solid var(--color-border)',
          padding: '0 28px',
          flex: '1 1 120px',
        }}
      >
        Edit & Resubmit
      </button>

      <button
        onClick={() => onAction({ draftId, action: 'reject' })}
        disabled={disabled}
        style={{
          backgroundColor: 'transparent',
          color: 'var(--color-accent)',
          border: `1px solid var(--color-accent)`,
          padding: '0 28px',
          flex: '1 1 120px',
        }}
      >
        Reject
      </button>
    </div>
  )
}
