KEY=$( terraform output -raw primary_key )
URL=$( terraform output -raw api_url )

echo sending test1.pdf to $URL

curl \
  -D headers.txt \
  -o body.json \
  -X POST \
  -H "Ocp-Apim-Subscription-Key: $KEY" \
  -H "Ocp-Apim-Trace: true" \
  -H "Content-Type: application/pdf" \
  "$URL" \
  --data-binary @./tests/data/test1.pdf

echo "=== Headers ==="
cat headers.txt

echo "=== Body ==="
cat body.json
