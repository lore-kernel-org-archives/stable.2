Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797853770;
	b=cYcCDi3Tpj4+yd0flahJv0/AhowOb1dJZrHjSOd+7h8ZWK4X4iE6mwADXYIpq1nHAEII
	 SkKL7BDD/TbjouWHr3TDQFAzpI9VWFvf4+hiWji+hN5VpNQKdo3lTtq2j++ywaAzuxw42
	 JJSmVBhnh+r18VSpcSiplOXb78jgtC78ERgobkuFlJhYAlY43D5IgM0p2atDZQ6iStLOg
	 V3to0pA7p+eOeDmldZY98KOBd6mwqT7BwXg/6xNYhg40hhnpVo+SlqPbKvdeYhnRF68Sg
	 1bYPspUHF4SKmORJLXSgeOq/EyKOda1MoaheYTnz99JB47uoYRWTZn4ywKNyIxJVupQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853770;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=BJPNz7TuK7R7+2ttKfX/+Z5M0UBJ+xdGnTAEWfw6sFo=;
	b=nNmluoSu7KrJVOV2K76Z3FRWirCV146at9EBeHjLJ6dAJXG6sjlq1x6yovgiY3McvM7h
	 PwYWYvqgVfh5QwJhgeATMbEQVS4A5phYuHlfFg02UmOngYSEYj60H6mUuvQ80r4BRSXKs
	 IF1d4zJf1/qESK4qK1df+lN5nVL5q/3aQ7bKmj5CfLwzZ4gwmkT9a4sdKQ2r6A+zrzxLp
	 2MO6VHDCRWC4EAp51hLoOipD9fmIL4OVuprqJ/jZW7SxgZzJJSVR2JJJRRwhi1Ct/BrQR
	 i6FzT1t9fHTC6g/+cFmKhRI/AHwwUL4UhnHZ99uTT0XP1iuxlKTjPJ+C56xki56cIng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g29tz6kq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.70
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013070.outbound.protection.outlook.com [40.107.162.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAF9606A31A;
	Mon, 21 Dec 2026 11:49:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=g29tz6kq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LSMF6MSaPAP09QsbUGg9W+qof9bbC5li1xHrfj3D/talrkGC8NwRl4QMyrpWu4zyVU6rSpT6HvOvIctFyadPr4zX+JeijaE1C8gGpfaNyK6KPeLJ/lMNs3XpjZEjQO+r/WD1d6dKTR/IDFthnDX4UweXMNTRBIBVuDKjMqLXvwYlsqxTxPOGdqRKBFH3fGibSu8GNY1RHXkDJE/YEGakgtidI2e0WShiNNZx1OLFFab5NhXBm9k9TuxsphWLUl/J/+I+/CdXXflumxQZtUnE11ams1+Y6UE30MmnIsZyN6uTAmduTXsT5DtQXDarcEKMMxS4akuUU65DtG3kFasZwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BJPNz7TuK7R7+2ttKfX/+Z5M0UBJ+xdGnTAEWfw6sFo=;
 b=lTQ6lGe2YOC4nG3Ca8BUZ420KyAZX9KTlKGbAhNid4bcsXXVmS1on8f3KSRCRaHvJz821Gj2uT0yUU8I4DJDUf42Q35aXYcuOJt4NA7aJSiWAdi9kZ+op1tq6g3bcchydHYPVtF+cJpxlmJR9iY7twPpfLL1P9IR3YlFzl5xZLA6KsUjeWFT+gYyUyPBhVOQzVpeScE0czHpvSaxgQ0Y2xzcb6DOfrXXyIKoDJUEU7kscX1OVjYlBEcHSYtQZLw+Ef+EFfaDft9E7ypJZCEzlB0s6u2tlrq5YMDbQeafBAIW7/bYlwiPQhR5bkW3kqE25ynAo59I3R6j5gBzycUBYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BJPNz7TuK7R7+2ttKfX/+Z5M0UBJ+xdGnTAEWfw6sFo=;
 b=g29tz6kq9oFJ40aFUUkgAU2HQcFZCcUoO/LNjjatabOffudWasBMkJop/JFnzZi26WxDb7Mmfhv8RPHEaRraU0IMwbfbDej5xa0fYAcEsBGBgpBymGV47Hw5qCGB8P0oOIn7W5ulqNjcX6q0Ui7NCOZ+I7OBwCGVmQRiBVKMgtVIiSuU6071yr8hqgbzhRUNNwNJw+Bf7/CsrhrhU3Cl5kK24Lf9LPCxmVZdJyBAMbDwkCE/iFyFaVZWyAs+6euqYdMPRGZreHZTKwDNcZ6+RQPnXk4nNWpBq7naZdKn2Gj8sY9jndCd0NhY3KKX3Pa6y9tiFU18SCUm7y+J43YtBw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com (2603:10a6:800:1af::22)
 by VI0PR04MB11890.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 11:49:26 +0000
Received: from VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859]) by VE1PR04MB7280.eurprd04.prod.outlook.com
 ([fe80::92fd:f75a:a302:f859%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 11:49:26 +0000
From: jeff.chen_1@oss.nxp.com
To: linux-wireless@vger.kernel.org
Cc: johannes@sipsolutions.net,
	francesco@dolcini.it,
	Jeff Chen <jeff.chen_1@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH wireless 2/2] wifi: nxpwifi: avoid stale SDIO work bits
Date: Mon, 21 Dec 2026 19:48:11 +0800
Message-Id: <20261221114811.42407-3-jeff.chen_1@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
References: <20261221114811.42407-1-jeff.chen_1@oss.nxp.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0001.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:2::10) To VE1PR04MB7280.eurprd04.prod.outlook.com
 (2603:10a6:800:1af::22)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: VE1PR04MB7280:EE_|VI0PR04MB11890:EE_
X-MS-PublicTrafficType: Email
client-request-id: b6c24598-8833-4e0e-8175-67f5894d4e01
request-id: a2d4b4f9-4653-4e74-24ce-08df5f58768d
X-MS-Office365-Filtering-Correlation-Id: a2d4b4f9-4653-4e74-24ce-08df5f58768d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|19092799006|18002099003|22082099003|10067099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	spXXNUSi63MAmvtnHkfENA/sTgLRao72JOFMgUpC3gXR6BMQAUkT0m+pNRpE94dghNROA8gW9b8dgGmGeW6A0A6dh6VihPX4OksiLmuLyrJv/5iUuYBLsbmeSnKp/+UFtRb6xFI51rgWDt0ZYG/lAs1OmVwd3SN6eJyo/4Gg/X5vY2USLvdrr0ZWa7884ZVeHteLsyRKIcdIyPLhpns+LrY8fi0FeZDHKhGmCVlmwmOtJYGtfm6GjDVm+WOlQghI3t49TYCF8iAqlCCFBFwtKxWeUzay1crCCxSlMubQXfIRHtV0XE/pJpvgpgy137epCrZJ54NRvjE6Vk+mXhS1wWCKolV+1NwyG4tcCCbJwCaYxa+nSwshSSLuQQlRpn2hz+dfN9+to+GrMcK9a/gtCDsDiKWN9mKGQqpoLw/0VMJAjtYExiVzKEwtZHBBXzx2nR7nfF1S8dPYKnslC3tImJj1kYdnOqf90tsJAEo8PQk905li8OlMlvra2AvO4PS73SpXpecwE/KW8ECHYeBJMZoVd+cRUt1NLLKQ7gUCJ39JKy8dGzc6YNxn/h5zd4PfeY6ywhiGPzxuGcZSQFJpon23a8lGSeD5W03h+XUq8AuMsi5YrCNlumf303QkudWb9EKT0eD3Wvg1MH111KTPfu1B95b8A5O6sym4rBkE788=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZC1LqcA3DN5Hw7N+/osITC01+DxCNl8tWYHEx8ohxbyz4YXj8hu8PBGEyh6D?=
 =?us-ascii?Q?SgrParQHkt4BvYXWtcPdvN+hISrZ+K3y41gaVgTShONXtOczI2kYWcRng3Ww?=
 =?us-ascii?Q?gq9+e7v69JJNZobY9r2SKZ4Zcg8fi2nmxxDBFjtrWK3KTXgQi9CbEflxOaia?=
 =?us-ascii?Q?GrqX0IbRvvaMyNs93WaoiaCQyDwZdAyF12pUKbkLZv11Sbhtyvl/WjItyeMw?=
 =?us-ascii?Q?rTIdOZoG4mvWjvkqKxwkYkY1bCvJN4gk1kvReVuZLM0KukAq9xOqLXO7nZ9M?=
 =?us-ascii?Q?rBg1R55ZVftTWEjC7KYhUM1oEFa2eZnD2lXDrZmjqaGX3IMJBMCFursi1rz4?=
 =?us-ascii?Q?rHbd8ATON0hjvjTPH/nhuxLad1Mr52nWF5ojYDEOXBkZDAGWTlEPPg1MNWo2?=
 =?us-ascii?Q?dC/cmrw3K8aA/6GvtO7ys3hSNUE/9+/pXm3vnRf6mxw40IMN5ZxYGVEtozHQ?=
 =?us-ascii?Q?ayIsAIHHKLrSF7gfGMTAXUy2NljzSdS8CbixaROVg9XitloOQumnvSQ0NLwJ?=
 =?us-ascii?Q?6ZDTOqjCuExJz12rhOcYNYl/tEGaNncPEfJbDGotPg+7jkDMmq/zv3INgV1j?=
 =?us-ascii?Q?4hnl+1mNo2qh8FzdVMc0HnKlm2etV1H4RPdH5wvJaqKa3nXPnbDnzeOf/5SG?=
 =?us-ascii?Q?zgieSPfkSjmfnyHoXGt1ourzByXfH9HJs+0m6ZEr+t92pE3DTOMVTXwNcM8Z?=
 =?us-ascii?Q?ri3Xd/MHPVUVmPSL1nPgceSLimf1aqG2EdMvH6K19NHdtWJIH9ixBX88p9b/?=
 =?us-ascii?Q?LlwTAATLFz920n3okTAyIqjwoMDZZJl/FoeeNDHsqdVdcwoqPIBQR6twPuxx?=
 =?us-ascii?Q?z7Ltk7QM35MyKMyJe5nWuwEZpWg2xVX4pk/NmNsUAhbbhbknL8+/GLD8KSal?=
 =?us-ascii?Q?kuOR8xPe3ucjEqFBJ2z7DBJ48PjR9XvyfI0ik1QtWeOBGlqtY+OAHyZtLekm?=
 =?us-ascii?Q?my92BcV9ji5DzXYrgtF7vwz4pMI6tIMLc2H9JXoTgtYo2bdMdPuBmIgLO+Nt?=
 =?us-ascii?Q?LYmKEJ/8XD0xEVA486S811VP3TSBVpSKrWnmo2oI9uxoXWCw1O/1TOoeyJDj?=
 =?us-ascii?Q?d/2o0JxdKRZ47397aVz55qCOL6MpAxVJzWGxvpCVaAS/ylkZFQcFMdScB5Gc?=
 =?us-ascii?Q?760TlcD9gKr/z1Q9hkvWweM/GmCIq/b2wj6UpLI52IMftEFlx4PE8m60ocjo?=
 =?us-ascii?Q?52CneM4b3YyKAY9Ikbyyaw58/ilo+evSeBK5uoVeBsS6tWTuvuHWuNIdMDT8?=
 =?us-ascii?Q?dZ5oCWBLd3bZJJyYXgiJ6P27Mw3EOCJsyPpW2biG4PPcoQtYaExRKhkH+tVB?=
 =?us-ascii?Q?DTUEkta+NOulssUxFG0NB5vOhDALpuuXDwqDjbmDuaDcSbIsM2Z7bI+w7RKU?=
 =?us-ascii?Q?WC/UgAF6rfTPS0X1wFvhvHxszOOvLVwfq9CeUCcfeyWf+gfK638S4++82vK8?=
 =?us-ascii?Q?8ce2kPg7S6zVn24sJGvN1IP17aba0KCXwtkkpSsOv0oHMvDWD1gc/c0tj/mO?=
 =?us-ascii?Q?T68EWs2948vJfKXT8pB9EqyZG0/qTnp5xh8AwFZBQxOkl6MOgAT5t07AY8c1?=
 =?us-ascii?Q?kNZJnLExZRHBX7nDkktzzCkPLwwyS8MBPNUYjjDVa+pkdxh3haAFun9gjbdP?=
 =?us-ascii?Q?oejQmR1AqhU3K9h0JgqnvKs3xtFjjodymc/fxS4JLZRTgNFQNbQZ/D3FoPpu?=
 =?us-ascii?Q?LaVl92Jkjywpxs/emxa1DpN1cLLbK52OvN2ctPcVDWw8h4B3fRNio6nDi8Nr?=
 =?us-ascii?Q?h2mmD20T82IG0h3G3euNE0ykXtn8uPkU8KsCuv0IKjT71jHAbpcf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a2d4b4f9-4653-4e74-24ce-08df5f58768d
X-MS-Exchange-CrossTenant-AuthSource: VE1PR04MB7280.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:49:26.1840
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8RTAstVOIWCTmQb/kuTZ4fYcig2b8ob5oQ9woWEEYEQVvGB92MZ0xeR87eGnK9giRfgD4g/edKIys9sxe0Ey6LF34vw0DEKRBMgq5N1HMl/8d8dYogF1+chs0sqg3utk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB11890

From: Jeff Chen <jeff.chen_1@nxp.com>

nxpwifi_sdio_queue_work() sets the request bit before checking the
adapter state. If queueing is refused, the bit remains set and
subsequent requests are dropped even after queueing is allowed again.

This can happen when a request is made during suspend, leaving a
stale bit that blocks further requests after resume.

Check the adapter state before setting the request bit.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
---
 drivers/net/wireless/nxp/nxpwifi/sdio.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/sdio.c b/drivers/net/wireless/nxp/nxpwifi/sdio.c
index 9d7929ead9bb..c2feb80713be 100644
--- a/drivers/net/wireless/nxp/nxpwifi/sdio.c
+++ b/drivers/net/wireless/nxp/nxpwifi/sdio.c
@@ -464,15 +464,13 @@ static void nxpwifi_sdio_queue_work(struct sdio_mmc_card *card, int bit)
 {
 	unsigned long *flags = &card->adapter->work_flags;
 
-	if (test_and_set_bit(bit, &card->work_flags))
-		return;
-
 	if (test_bit(NXPWIFI_SURPRISE_REMOVED, flags) ||
 	    test_bit(NXPWIFI_IS_CMD_TIMEDOUT, flags) ||
 	    test_bit(NXPWIFI_IS_SUSPENDED, flags))
 		return;
 
-	schedule_work(&card->work);
+	if (!test_and_set_bit(bit, &card->work_flags))
+		schedule_work(&card->work);
 }
 
 static void nxpwifi_sdio_coredump(struct device *dev)
-- 
2.34.1

