# Inference price ladder

## Question

On the same day, from the same lab, how much more does the top model cost than the smallest one?

## Finding

80 times. At both OpenAI and Anthropic, the top model lists at $40.00 per 1 million output tokens and the smallest at $0.50. At 1 billion output tokens a month, that is $40,000 against $500.

![Same lab, same day: the top model costs 80x the smallest](inference-price-ladder.png)

## Data

List price per 1 million tokens, standard tier, taken from the OpenAI and Anthropic public pricing pages on December 27, 2026. Eight models, four from each lab. The table is in `setup.sql`.

## Queries

| File | What it answers |
|---|---|
| `01_models_by_output_price.sql` | Every model, most expensive first |
| `02_price_ratio_by_lab.sql` | Highest and lowest output price at each lab, and the ratio between them |
| `03_monthly_cost_per_billion_tokens.sql` | What 1 billion output tokens a month costs on each model |

Query 3 does not apply the Claude Haiku 5.5 prompt-size condition, so its $500 figure holds only for prompts of 100,000 tokens or fewer.

## How to run

The queries are plain SQL and were run in SQLite.

1. Open any SQLite tool, for example sqliteonline.com.
2. Run `setup.sql` to create the table.
3. Run the three query files in order.

## What this cannot show

- These are list prices. They leave out volume discounts, batch pricing and cached-input pricing.
- The Claude Haiku 5.5 price applies to prompts of 100,000 tokens or fewer.
- Price per token is one input to a bill. The other is how many tokens a task uses, and that differs by model and by task.
- Prices change. This is one day.
