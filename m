Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826993;
	b=h72E6zEU/PQ+723Ng+WCVO5JKSWTa7m21WZUm0fJWwZAe1Q2/qQwvaJSxIGmoqBwXRpX
	 FlhMJZ3s1QpqMet9q77DKXZOA8fhYg8yUO+GLAoQQ08RFbOp/Nq3sgfS/By2l1GUG75IN
	 ALE/HU7Fy9O48LOYH4UKzXkBUeXPHTsZABw3XrF0oDoWnmC6er2/RDNlHMGwfKjAEFl5M
	 1Wlq7EaClAt5UIyzb2qvAVoZzE/exXoo1hlyU0jQ3HK8gpHGcGgmRt4nmOtM/kbpE6Q90
	 9WmLlFVb6mZU0i8IJDhYugkkM3T6/qioPHmaQfKNp783198kNCLiYg/Cuw3D+oX3fIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826993;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DaDwdnAMglZqjbGFlxpQudNTRqQgHZkuyxVnH7P8QoY=;
	b=w8z9KWHWmNNuCYe1nxf/W1MMhcnMuBzdoLZSRGbnMIhEEOuY5NWmncAshTO+OnkxkMsV
	 DGAafIHXDPcIZx8MLevDQ+yGcNEONis5V8lD4xkeYf3oHsl+3BqWJaxAokcKtHxFTnS5k
	 QDmURWP8LkoXxOC4FVZbhSecuhglatH2K0JDmOwpWdYuaI4UsRwpmq9KgeDG6uWTs4nPK
	 +EVcRK2jUuZfOzmwsebnV5aaWTSsG3dhUkTebqE7+0hMwhzbGb2bSceO8cuMxIdD4Ei6T
	 PnOVOHdrKbl/MhfvBASulIL/GvmTOXNTufOIwKib0sitJzZPaX52U6hRkLqWtjz7IHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Kskjal+F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.60
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011060.outbound.protection.outlook.com [52.101.70.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50396606A32F;
	Wed,  9 Dec 2026 14:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50396606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=Kskjal+F
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TP172g0ajhnkX+GDd52N/K7GCwIFpu8FyYpRslCcV5gWZRQzGzAyNr2xArYCpR/71NTcNgFwQrsjG2f2/rH0KnBrImhQYZ4h8VmeaSdayH+Hd25f707R1yUtOIchazKZWfE1ScF7SP9SxHXNDcNyiI8WDOqJ+tDvZhlPH5kMybrqL5RwtGmSa3FpVZKjpxwhE74ftAaM6TW8WeEDv9umUvz9lL56LVy73tuG4aVxgcAUbyx7Oc/VHF6usDFuVaZmKf3gjsCXciWwhvKhpnUf97DayRQEkev7tl9W867OifnbSD0Pq5Ut7RUOWBQCU+WjgKNjfgsj6M3r/64UFZFbSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DaDwdnAMglZqjbGFlxpQudNTRqQgHZkuyxVnH7P8QoY=;
 b=uvLWlDY7WrYenhrziJO2H3XfPjoj3If48NI1USkec055TmI2QwjSt0kad8UfBrGZvTP+Y0sQClIKYwA9VThzFLQqb3GWLX0Ilo6tatVaeQtqoswOmxz1jlHY2HLGJ6KwW9/eIivwpNpURxurliauiaFWgnOgWS+minIeCr0ld4ZfE2ciZTyxlEbMM8j96VoupYmIczePEONdnnBgUTlWCs7ucdaZryzWEChX/Xlwf+j4GJtBjjyQxiVn4Bo+ckeCQJqlTBoyP+eOiKPxJHaifOMjOXLnkrlFoRam6K0gTwM2WZmck2LpVgNqr5HZRa+vuvY5eyjGosyFmjUFkq1GTQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DaDwdnAMglZqjbGFlxpQudNTRqQgHZkuyxVnH7P8QoY=;
 b=Kskjal+F9tiAeqxdvW1gCR+QiiFgcknHG0JHBoc4ciVTJo5HQ9aQ2JDN+BFYJe6OR8JhL/OGR/wUMsl/mKAIDO4y+dVIWOLLB2ZbpD38esf9ywAWSsYIZ5nf0BlM4FNhde6IS7f1heDE5ReMERporSoyjEx6Zulf7EFlIMJWpgzV4D394NP3Zb6aWP4G3VHU+6QYsDhF144E+96yiytDa4ckZv3iEsSrCghQDHuygjFBhoZftrxLTNpPzlVCcLcN3rfxqadHn58Xps5zYswG5mnh3sCBFvmz5s3Uyuf985SozpXHENvwZdJeGDhJBWn2kSpPwJFKjPpWGeL45ShZ5w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by DUYPR04MB12644.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 14:36:28 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%6]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 14:36:28 +0000
From: Stefan Ghetu <stefan.ghetu@nxp.com>
To: Wei Fang <wei.fang@nxp.com>,
	Clark Wang <xiaoning.wang@nxp.com>,
	Richard Cochran <richardcochran@gmail.com>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Frank Li <Frank.Li@nxp.com>,
	LnxRevLi@nxp.com,
	imx@lists.linux.dev,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Stefan Ghetu <stefan.ghetu@nxp.com>
Subject: [PATCH net] ptp: netc: Clear TMR_OFF when reinitializing the timer
Date: Wed,  9 Dec 2026 16:36:15 +0200
Message-ID: <20261209143615.312548-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: AS4P192CA0016.EURP192.PROD.OUTLOOK.COM
 (2603:10a6:20b:5e1::11) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|DUYPR04MB12644:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5db3573c-754d-4aa4-b7e0-b6fbab9adde7
request-id: fd64329c-152e-4a1a-c0b6-08df5601cf06
X-MS-Office365-Filtering-Correlation-Id: fd64329c-152e-4a1a-c0b6-08df5601cf06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|376014|7416014|1800799024|56012099006|11063799006|6133799003|18002099003|10067099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	XerB8j9N9EEEjtfuts3GrIEtHYvfAB/hv5APF9hQSU79wkXgwE5xVedd+V2M0ee3ODl2jQzAhrO6I/cl2pOgWXXhpevYyzWVqb7h5lQyoQsVos3j088cF0KCjYwjOPJ0kfHnTI64A4WvBsG9iDIPszxbalf3oqLnMjX7jEtP1mk5hpra8s4gGw6G1J9eoemnck9xQ2Jhc2b+Bd+faKfSXDwEVLoY+oIRUV+UdouAnpupoR2Z46rt42AqZw8IdlIqM93GTqM+8diRDJIYqW8RanCjJN4sKBJlq0H5y7zQ8dA7RKvCtyRs+zeon2t3peMJSS2FFQExE55zijVy3hVJukHF8VeBbmER+eZE1jB3Ks6slHvFkajq69dkvObeau1QnqslPRx6IcpBhUCYkJptryrTSq1bMlQYdi3htvMxw2NCpx0t2Q3eT8KWKjDyCHxg+ScnlsJyL26vCAS81hyqwLASMSzP/oHGhqdvIeYXacM/Ih28IpJUo8FfmPI4T2PqJ6QElA1/pBaj7QHFdi++W2liLm8Y/d68P3yp/AFGZ3aFkauyh9FAfcaLD8LvWFvDm7N6HGJLabCZK6fEra+94G9CXZP4QJSkZ/49mPhEDw+pzPIoMYTwKOXcSKTp1fsoWeO7BdL1X3feaGvt1vuoEaVkXIscHzvb49sVJwWMsKg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(11063799006)(6133799003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?iT7zVmgc7jxwgyN5u6z41HDtp2MOFpy6iK61scNtBFSfyCC4zMfPpRqHFSsC?=
 =?us-ascii?Q?CXtuasS70LdPcN5KZVa+dnytO3gHu/DlwpOl8vj1c3K7C4/+952zIbxgCCTU?=
 =?us-ascii?Q?leTkDrsdMXcykPVqPkd+azVFjeZHFmGKgHxGnn8tlRHtap5oc3b+5C4FinVg?=
 =?us-ascii?Q?HTzAglJnF7OsyM7io6rAYX2e7uAemO0C87RPBb0zEDf3PkC7X1wYuXPcm4V9?=
 =?us-ascii?Q?G32qMskt5zmjp7S4ULmlNGAfl3LSWxLOaiyytV6OOPiA2/0k9Dch61LuWn2y?=
 =?us-ascii?Q?4kCSJtmFG5Xad3QcIacfDmkYcQ7YRc7qnjB5DBKrscjik40Go6Zt5kJ8Ck8r?=
 =?us-ascii?Q?JS/h92IklkZCe/8uw1Tzud+8/DRkhyp7KPJygIG9AOox2My8fNOYEFI5RliY?=
 =?us-ascii?Q?q+oMLslXweOnBzQmRSymvDiTcjRcVEhjAkRisrDY+qxpLpxSLmTR03vGliki?=
 =?us-ascii?Q?hSOyCeyTiME5MWVLeSWleSL+E+khqIcWdxsDwpuTklVgnsvxXTvpACvFZFkP?=
 =?us-ascii?Q?xJ3MH1+GLC6Zko6D1RKOJrypyv02rxUoPRxKQ9u/5aunLClAzea8JYTo9dIQ?=
 =?us-ascii?Q?OQPepxyK812J1fU8mqU2q/z6hlYE3NhzLl4uv05VzWLYRU0bDceHDOssJxn7?=
 =?us-ascii?Q?YAKMycnJhSaS/HOiONuqIU4ZI2N82nn8txAkk+d0LBu8bEu3IR4wCmA9rmAZ?=
 =?us-ascii?Q?0/z7E6coBacU5JUjOJHsglDPOrW49JlKamn15XMyTI/t/QCwH8H9gu1QXQVl?=
 =?us-ascii?Q?FWtBX3By9yME4qacJtTg8RCIGy76uvyCYinD52a+2EjU7KE2sTWGTFRNzDkC?=
 =?us-ascii?Q?Hsq2e1TNsAwTc2Cuir0+ZqYunfdrAR3nKM1uYrc0bjf216YCAAkRDdElV3cT?=
 =?us-ascii?Q?ZLFIAtZKK2IGkUafdBfJkPVH3RaGoXziyjPs2wrOK5hTKx+QfGfDjEVFFNpU?=
 =?us-ascii?Q?PqFB5Dwj+hrveI1S3CJdCpuQhFAEsj9CmxwEgZEsRc7t0ZWsQWTjipo9bdZa?=
 =?us-ascii?Q?tKt66wOsMCsPyzFJ/g7sh5sjBnmwKHOF7QGeeoaGciqonjquSpftzFPg4+Ys?=
 =?us-ascii?Q?8PFIN0ChEIHzxzbNBzzNvo1dMq3Wz1wXfWvAIWh9LZnMHTtRS6J5/mLWZWd+?=
 =?us-ascii?Q?S7FI2B0dV8uckQN85H+FuezjgxISB3R0QgoTraKx0dlaDUv1ME91vxo/ym1c?=
 =?us-ascii?Q?ukANK5cXU6ulWf0Ixcr/VNB5PHW0aUPtsE9TSei1YdreE4XuifKTkKhmGNIi?=
 =?us-ascii?Q?AasH/zZapBDFIINYtlFZIEMPcR91IxxUG4YNlG79PnqjoqHDM95bdKAKBCip?=
 =?us-ascii?Q?kXSoXCcaNB2mqKwIqoRMKAyNi9jWzcMYj64Hxzj1bTBkR8uogfcD5pkQuJ9K?=
 =?us-ascii?Q?FX5TTxRpoUaVWqmQpNe3QucuTWYkDk5tjw2QDN28VMYTzjl7nZ2HS0ftueOT?=
 =?us-ascii?Q?05j0KToXRK8rAKht+un493lF4Ba6I9H6JBVnTMjvHL7m1XAdaOrj9Mql9KHD?=
 =?us-ascii?Q?g0pqZps7oZPMrmOfJoLXf4FuFGFWNoupFsRtmDwMyiBdZ5iM++BAmGYkLq/L?=
 =?us-ascii?Q?1+C4ndQHpko6PkjLLm6iyAbzWV1wZPyNUOFVc8XqfDOyNCjXT8CNaqHSsY3g?=
 =?us-ascii?Q?tT6AFoByxwuRa6VKTZSyJTEAr/oMdPJKk14XbGf4bm2gI5JN1sKwq6cnEa3r?=
 =?us-ascii?Q?szF5S6zMOieFNUg13fPEEsWKgZLnZ8LvZbI641WLpCtdthIw?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd64329c-152e-4a1a-c0b6-08df5601cf06
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:36:27.9695
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 86JrVYzJkmmrcFXke33mhTJL6fRRGXvXCx8ez4go8K13M9hCl6rjYntJLiTwq9GsMJcGjw8G7/JeUrNZo5Lj7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DUYPR04MB12644

From: Clark Wang <xiaoning.wang@nxp.com>

After a warm reset, the NETC timer clears TMR_OFF, TMR_CNT and
TMR_CUR_TIME, but the timer clock domain keeps an internal copy of
TMR_OFF. When software re-enables the timer, TMR_CNT restarts from the
value programmed by software, while TMR_CUR_TIME still tracks the stale
offset until TMR_OFF is written again.

netc_timer_init() writes TMR_OFF before reprogramming TMR_CNT, so the
stale internal copy is not refreshed. This can bring the PTP clock back
with an old offset on reinitialization paths such as resume.

Write 0 to TMR_OFF again after TMR_CNT has been programmed, so
TMR_CUR_TIME follows the freshly initialized counter value.

Fixes: 87a201d59963 ("ptp: netc: add NETC V4 Timer PTP driver support")
Signed-off-by: Clark Wang <xiaoning.wang@nxp.com>
Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
---
 drivers/ptp/ptp_netc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ptp/ptp_netc.c b/drivers/ptp/ptp_netc.c
index 1a327a7..0cf34ec 100644
--- a/drivers/ptp/ptp_netc.c
+++ b/drivers/ptp/ptp_netc.c
@@ -787,6 +787,7 @@ static void netc_timer_init(struct netc_timer *priv)
 	ktime_get_real_ts64(&now);
 	ns = timespec64_to_ns(&now);
 	netc_timer_cnt_write(priv, ns);
+	netc_timer_offset_write(priv, 0);
 
 	/* Allow atomic writes to TCLK_PERIOD and TMR_ADD, An update to
 	 * TCLK_PERIOD does not take effect until TMR_ADD is written.
-- 
2.53.0

