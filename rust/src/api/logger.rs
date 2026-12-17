use std::sync::{Arc, OnceLock};

use logforth::{
    append::{
        asynchronous::{Async, AsyncBuilder, AsyncGuard},
        Filtered, Stderr, Stdout,
    },
    error::Error,
    filter::{rustlog::RustLogFilterBuilder, Filter, LevelFilter},
    layout::{json::JsonLayout, text::TextLayout},
    record::Level,
    Logger,
};

use crate::api::logger;

pub struct Loggers {
    general: Logger,
    query: Logger,
    compaction: Logger,

    _guard: AsyncGuard,
}

static LOGGERS: OnceLock<Loggers> = OnceLock::new();
static NOOP_LOGGER: Logger = Logger::noop();

pub fn general_logger() -> &'static Logger {
    LOGGERS
        .get()
        .map_or(&NOOP_LOGGER, |loggers| &loggers.general)
}

pub fn init() -> Result<(), Error> {
    if LOGGERS.get().is_some() {
        return Ok(());
    }

    fn channel_logger(
        channel: &'static str,
        json_filter: impl Filter,
        json_appender: &Async,
        alert_appender: &Arc<Stderr>,
    ) -> Logger {
        logforth::builder()
            .fields([("service", "warehouse"), ("channel", channel)])
            .append(Filtered::new(json_appender.clone()).filter(json_filter))
            .append(
                Filtered::new(alert_appender.clone())
                    .filter(LevelFilter::MoreSevereEqual(Level::Warn)),
            )
            .build()
    }

    if LOGGERS.get().is_some() {
        return Err(Error::new("loggers already initialized"));
    }

    let (json_appender, guard) = AsyncBuilder::new("example-json")
        .append(Stdout::new().layout(JsonLayout::new().utc()))
        .build()?;
    let alert_appender = Arc::new(Stderr::new().layout(TextLayout::new().utc()));
    let general_filter = RustLogFilterBuilder::from_default_env_or("info")?.build();
    let set = LOGGERS.set(Loggers {
        general: channel_logger("general", general_filter, &json_appender, &alert_appender),
        query: channel_logger(
            "query",
            LevelFilter::MoreSevereEqual(Level::Debug),
            &json_appender,
            &alert_appender,
        ),
        compaction: channel_logger(
            "compaction",
            LevelFilter::MoreSevereEqual(Level::Info),
            &json_appender,
            &alert_appender,
        ),
        _guard: guard,
    });
    set.map_err(|_| Error::new("Loggers already initialized"));

    Ok(())
}

pub fn execute(file_name: &str, content: &str) {
    if let Err(err) = init() {
        eprintln!("failed to initialize logger: {err}");
    }
    let logger = general_logger();
    logforth::info!(
        logger,
        ["file_name" = file_name, "content" = content],
        "Testing"
    );
}
