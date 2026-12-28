-- List price per 1 million tokens, standard tier, in US dollars.
-- Source: OpenAI and Anthropic public pricing pages, as of December 27, 2026.

CREATE TABLE prices (lab TEXT, model TEXT, input_price REAL, output_price REAL);

INSERT INTO prices VALUES
('OpenAI','gpt-6.3-astra',8.00,40.00),
('OpenAI','gpt-6.2-sol',2.00,10.00),
('OpenAI','gpt-6.1-terra',1.00,5.00),
('OpenAI','gpt-6-luna',0.10,0.50),
('Anthropic','Claude Fable 5.2',8.00,40.00),
('Anthropic','Claude Opus 5.6',4.00,20.00),
('Anthropic','Claude Sonnet 5.6',2.00,10.00),
('Anthropic','Claude Haiku 5.5',0.10,0.50);
