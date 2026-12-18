use serde_derive::Deserialize;
use serde_derive::Serialize;
use serde_json::Value;

#[derive(Default, Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct SearchResult {
    pub query: String,
    pub results: Vec<Content>,
    pub answers: Vec<Value>,
    pub corrections: Vec<Value>,
    pub infoboxes: Vec<Value>,
    pub suggestions: Vec<Value>,
    #[serde(rename = "unresponsive_engines")]
    pub unresponsive_engines: Vec<Vec<String>>,
}

#[derive(Default, Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(rename_all = "camelCase")]
pub struct Content {
    pub template: String,
    pub title: String,
    pub content: String,
    #[serde(rename = "img_src")]
    pub img_src: String,
    #[serde(rename = "iframe_src")]
    pub iframe_src: String,
    #[serde(rename = "audio_src")]
    pub audio_src: String,
    pub thumbnail: String,
    pub published_date: Value,
    pub pubdate: String,
    pub length: Value,
    pub views: String,
    pub author: String,
    pub metadata: String,
    pub priority: String,
    pub engines: Vec<String>,
    #[serde(rename = "open_group")]
    pub open_group: bool,
    #[serde(rename = "close_group")]
    pub close_group: bool,
    pub positions: Vec<i64>,
    pub score: f64,
    pub category: String,
    pub url: String,
    pub engine: String,
    #[serde(rename = "parsed_url")]
    pub parsed_url: Vec<String>,
}

impl std::fmt::Display for SearchResult {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        let json = serde_json::to_string_pretty(self).map_err(|_| std::fmt::Error)?;
        f.write_str(&json)
    }
}
