use std::collections::HashMap;

use reqwest::Error;

use crate::models::search_result::SearchResult;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct SearchEngine {}

pub trait SearchDocuments {
    async fn search_documents(query: &str) -> Result<SearchResult, Error>;
}

impl SearchDocuments for SearchEngine {
    async fn search_documents(query: &str) -> Result<SearchResult, Error> {
        let url = format!("http://localhost:8080/search?q={query:?}&format=json");
        let response = reqwest::get(&url).await?.json::<SearchResult>().await?;

        Ok(response)
    }
}
