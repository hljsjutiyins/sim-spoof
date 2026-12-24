let body = $response.body;
if (body) {
  body = body.replace(/4600\d+/g, "310004")
             .replace(/"sim_region"\s*:\s*"cn"/gi, '"sim_region":"us"')
             .replace(/"carrier[^"]*"\s*:\s*"[^"]*"/gi, '"carrier":"Verizon"')
             .replace(/"mcc_mnc"\s*:\s*"[^"]*"/gi, '"mcc_mnc":"310004"');
  $done({body});
} else $done({});
