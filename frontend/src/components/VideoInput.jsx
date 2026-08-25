import React, { useState, useRef } from 'react'
import axios from 'axios'
import './VideoInput.css'

function VideoInput({ onAnalysisComplete, onAnalysisStart, onError }) {
  const [url, setUrl] = useState('')
  const [dragActive, setDragActive] = useState(false)
  const fileInputRef = useRef(null)

  const handleUrlSubmit = async (e) => {
    e.preventDefault()
    
    if (!url.trim()) {
      onError('Please enter a valid URL')
      return
    }

    try {
      onAnalysisStart()
      
      const response = await axios.post('/api/process-url', { url })
      
      onAnalysisComplete(response.data.result)
    } catch (error) {
      onError(error.response?.data?.error || error.message || 'Failed to process video')
    }
  }

  const handleFileUpload = async (file) => {
    if (!file) return

    const formData = new FormData()
    formData.append('video', file)

    try {
      onAnalysisStart()
      
      const response = await axios.post('/api/process-upload', formData, {
        headers: {
          'Content-Type': 'multipart/form-data'
        }
      })
      
      onAnalysisComplete(response.data.result)
    } catch (error) {
      onError(error.response?.data?.error || error.message || 'Failed to process video')
    }
  }

  const handleFileSelect = (e) => {
    const file = e.target.files[0]
    handleFileUpload(file)
  }

  const handleDrag = (e) => {
    e.preventDefault()
    e.stopPropagation()
    if (e.type === 'dragenter' || e.type === 'dragover') {
      setDragActive(true)
    } else if (e.type === 'dragleave') {
      setDragActive(false)
    }
  }

  const handleDrop = (e) => {
    e.preventDefault()
    e.stopPropagation()
    setDragActive(false)

    if (e.dataTransfer.files && e.dataTransfer.files[0]) {
      handleFileUpload(e.dataTransfer.files[0])
    }
  }

  return (
    <div className="video-input-container">
      <div className="input-section">
        <h2>📎 Paste Video URL</h2>
        <form onSubmit={handleUrlSubmit}>
          <input
            type="text"
            value={url}
            onChange={(e) => setUrl(e.target.value)}
            placeholder="https://youtube.com/watch?v=... or TikTok, Instagram link"
            className="url-input"
          />
          <button type="submit" className="btn-primary">
            Analyze Video
          </button>
        </form>
        <div className="supported-platforms">
          <span>✅ YouTube</span>
          <span>✅ TikTok</span>
          <span>✅ Instagram</span>
        </div>
      </div>

      <div className="divider">
        <span>OR</span>
      </div>

      <div className="input-section">
        <h2>📤 Upload Video File</h2>
        <div
          className={`drop-zone ${dragActive ? 'active' : ''}`}
          onDragEnter={handleDrag}
          onDragLeave={handleDrag}
          onDragOver={handleDrag}
          onDrop={handleDrop}
          onClick={() => fileInputRef.current.click()}
        >
          <input
            ref={fileInputRef}
            type="file"
            accept="video/*"
            onChange={handleFileSelect}
            style={{ display: 'none' }}
          />
          <div className="drop-zone-content">
            <div className="upload-icon">📁</div>
            <p>Drag and drop a video file here</p>
            <p className="drop-zone-hint">or click to browse</p>
          </div>
        </div>
      </div>
    </div>
  )
}

export default VideoInput
