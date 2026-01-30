# Ultimate Guide to Using Eleven Labs API: Transform Text to Lifelike Speech in Minutes

## What is ElevenLabs?
ElevenLabs is an AI-powered Text-to-Speech (TTS) platform that generates:
Ultra-realistic voices
Natural emotions & intonation
Multiple languages
Voice cloning (advanced use)

Used for:
Audiobooks
AI assistants
Accessibility
Podcasts
Product demos

## How ElevenLabs API Works (High-Level)
Text
 ↓
ElevenLabs API
 ↓
AI Voice Model
 ↓
Audio (MP3 / WAV)

## Base API Details
Base URL
https://api.elevenlabs.io/v1


Auth Header
xi-api-key: YOUR_API_KEY


Content-Type
application/json

## Get Available Voices 
Request
GET /voices

Example (curl)
curl https://api.elevenlabs.io/v1/voices \
  -H "xi-api-key: YOUR_API_KEY"

Response (simplified)
{
  "voices": [
    {
      "voice_id": "21m00Tcm4TlvDq8ikWAM",
      "name": "Rachel"
    }
  ]
}

## Convert Text to Speech (Core Feature)
Endpoint
POST /text-to-speech/{voice_id}

Example Request (curl)
curl -X POST \
  "https://api.elevenlabs.io/v1/text-to-speech/21m00Tcm4TlvDq8ikWAM" \
  -H "xi-api-key: YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "text": "Hello Rahul! This is ElevenLabs speaking.",
    "model_id": "eleven_monolingual_v1",
    "voice_settings": {
      "stability": 0.5,
      "similarity_boost": 0.75
    }
  }' \
  --output speech.mp3

Output: speech.mp3