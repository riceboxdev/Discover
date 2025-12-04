// Infrastructure as Code configuration (Terraform/Cloud Deployment Manager)
// This file documents the required GCP/Firebase resources

resource "google_firebase_function" "content_processor" {
  name            = "discover-content-processor"
  runtime         = "nodejs18"
  available_memory_mb = 512
  timeout_sec     = 300
  entry_point     = "processContent"
  
  source_archive_url = "gs://YOUR_BUCKET/functions.zip"
  
  event_trigger {
    event_type = "google.storage.object.finalize"
    resource   = "gs://YOUR_FIREBASE_PROJECT_ID.appspot.com"
    failure_policy {
      retry = false
    }
  }
  
  environment_variables = {
    MONGODB_URI = var.mongodb_uri
    OPENAI_API_KEY = var.openai_api_key
  }
}

resource "google_firebase_function" "recommendation_engine" {
  name            = "discover-recommendation-engine"
  runtime         = "nodejs18"
  available_memory_mb = 256
  timeout_sec     = 60
  entry_point     = "getRecommendations"
  
  source_archive_url = "gs://YOUR_BUCKET/functions.zip"
  
  https_trigger_security_level = "SECURE_ALWAYS"
  
  environment_variables = {
    MONGODB_URI = var.mongodb_uri
  }
}

// MongoDB Atlas cluster should be set up in MongoDB Cloud console
// Database: discover
// Collections:
//   - pins
//   - boards
//   - users
//   - engagements
//   - search_guides
//
// Vector Search Index on pins.embedding (1536 dimensions for OpenAI)
