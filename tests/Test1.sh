KEY=$( terraform output -raw primary_key )
URL=$( terraform output -raw endpoint )

echo sending test1.pdf to $URL

curl -i -X POST \
  "${URL}/documentintelligence/documentModels/prebuilt-layout:analyze?_overload=analyzeDocument&api-version=2024-11-30" \
  -H "Ocp-Apim-Subscription-Key: ${KEY}" \
  -H "Content-Type: application/pdf" \
  --data-binary @./tests/data/test1.pdf
