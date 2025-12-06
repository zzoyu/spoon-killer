use std::time::Duration;
use std::thread;
use clap::Parser;

#[derive(Parser)]
#[command(name = "spoon")]
#[command(about = "A simple tool that keeps your service alive by sending periodic HTTP requests")]
#[command(version = "0.1.0")]
struct Cli {
    /// Target URL to ping
    url: String,
    
    /// Term unit in minutes (default: 5 minutes)
    #[arg(short = 't', long = "term", default_value_t = 5)]
    term: u64,
}

fn main() {
    let cli = Cli::parse();
    
    println!("Starting Service ping service...");
    println!("Target: {}", cli.url);
    println!("Interval: {} minutes\n", cli.term);

    loop {
        match ping_service(&cli.url) {
            Ok(_) => println!("✓ Ping successful"),
            Err(e) => eprintln!("✗ Ping failed: {}", e),
        }

        thread::sleep(Duration::from_secs(cli.term * 60));
    }
}

fn ping_service(url: &str) -> Result<(), Box<dyn std::error::Error>> {
    let response = ureq::get(url)
        .timeout(Duration::from_secs(10))
        .call()?;

    if response.status() == 200 {
        Ok(())
    } else {
        Err(format!("Unexpected status: {}", response.status()).into())
    }
}