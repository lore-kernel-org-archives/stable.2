Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796640613;
	b=DdGL1/aZQixWjNBBw/lgFKaqXWosYrNwADPGPWQJyrlYskpTpD95r4zrxjSB9hWPcO0d
	 Cu3uzPQe3T65OSGqhm0Bc0oPPUkeeTQ9MdrjXRaocNDXzIKTRyt8lSmPp5HJ2wCwcyJ3T
	 miuEVjqNeWQds1HPCK1q9W8GiwK+O88NCpsjhj3f2/uJ7fEumlqh8THTJODZ7k7HAE1UL
	 2a2iGU1uIn0OJ6E0twLxjUx1MdEeRNSM5C6dUVxKVpVKuBCRrlfeKhR9MXXgz4LYpsjyk
	 CCTm36KgN4OY1bj4wABLBhRzg7qNMVcsUVNnqh40vRJzZ08pyx6LB8Py5mYPmqvB3gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640613;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=0PbofwtQxnw0OcHsoQ1rWRVnKJSf7sWVTfkmvCaeRK4=;
	b=qvn98OzkiuTrk1AxoXTghr+lmrXjlN4iqN10Whh+A/3AwngUfUtqVG1piW6/xQ8Afmlz
	 A+3Ce+Sz2zipqQFM/il95Aeu+zdMWA1vc3IcNUnpbWI90a3INw8+d7bmbPzFtRWdWCiq1
	 m6FrHogTZvoRnEqJbn5sobGFctDxjZVN3n9eBFX3eH6XnLt4+/Yd0C8TsO2hQqJoWNGMS
	 uloPAxU8ncYRA2MHBJKBulS9yc/StXDKdNvD//jYC3s0Wo74zqhCuMnWefzBCKJnyXjnw
	 8LQC8anYtuaCWFrnWc9xvcgxXMWlDYf1oCKkpcfmG3+z2+zrTiJ097jFSjmwOEoVuGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="iJPuVb4/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.19
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011019.outbound.protection.outlook.com [52.101.65.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3262D606A31D;
	Mon,  7 Dec 2026 10:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3262D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=iJPuVb4/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rc+953jHAmUWvVhjr1NMbvTXISFYSCbhOV9VIf5C/JBXnpQ7EQkqy5HEs6xEXm4d8QA+rFO7JX/n36zOnkQ9XAzTuwsGhPkLUJ2X2R/0AS8XAywoViyGhY+hS+OxMknKpzZMqkA6NhhozEFwKoTN6spqSU4Kxall6GoC5sR3mrO24H17FfdtBEV+uE4MMU7NOyT/k+UF258iHrXzYWkGdBFXNcAo0OJ8xSQrFe2i6bCkUY/mx8qC1iNNIYmFcmbsiwOXkK3dJh2Dgey8kTRgXvQW/OAIc7kOAvw/cDXhQhTB9riXtMX4Bc0IKBPatnt4XazyEaE1x/c6fPYlYaBNqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0PbofwtQxnw0OcHsoQ1rWRVnKJSf7sWVTfkmvCaeRK4=;
 b=zR9p8WC9Seat5BxiZEDXwROBOJfLsl5yCEI5pBNj5r/EZQofefYzmw/QL73lg93mOUiFKTlyOs49k1bzo7HS1c/ALHx+hmnm6HVk6shpdEfKtUHnKBRyoWPo/PQx4O3hulEwgzpxz6xx8yifptBkJV/MwKdDsjVhu5bHjivguWO/rB3gDI8jlE9Ao1Wx6UOUP2abGFEpnAC5EFrArBHKVymmDxVNejQM8Je3XVen/igfbQIaQjarzVqndjN/F0xvIIT0FL6mL+TkHdOcO+GrIG3yc5rZLTGsx5CQ3OXp86DfbCGUm8Uu9PvkpGj5uZmQs5QzIqYqujUr/7EYLmFMEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0PbofwtQxnw0OcHsoQ1rWRVnKJSf7sWVTfkmvCaeRK4=;
 b=iJPuVb4/tzrMV36gBm6xDNEAA3R3ph7SHK1h911W4nmkhAhJiOkZAfFMAdGUNGsv2An1Sf1n8jcZWbGg4kwszRWwFQIRROm6KYbtOC44qQP1YOx33Idz7nArwsneJlKLjDR75x1+jsLIZFghXwfe3ekxwf7qzDNSIeMdrmOtnTVexY4tFUq9pqPIgvypXVFqJ8X8/IaTGkl7k4gb3cjqzuW1eRzBku/8zsiKxrcDeRB25rL+Cl7Qbi+KsuU6VLwXJU5rXBWX0iWZUe5X5YmdxTLgGWr2n4O6Lnlhd2qOzT18snJtUzBxUVuS8AWcbB39A5KyNDKK4AJcjr6Bxp0yhA==
Received: from VI1PR06CA0094.eurprd06.prod.outlook.com (2603:10a6:803:8c::23)
 by DB9PR10MB5308.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:336::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.8; Mon, 7 Dec 2026
 10:50:08 +0000
Received: from MI3PEPF0000848C.eurprd02.prod.outlook.com
 (2603:10a6:803:8c:cafe::5a) by VI1PR06CA0094.outlook.office365.com
 (2603:10a6:803:8c::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 10:50:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF0000848C.mail.protection.outlook.com (10.167.240.139) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 10:50:08 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:51:17 +0100
Received: from localhost (10.252.7.104) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 11:50:07 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Mon, 7 Dec 2026 11:49:04 +0100
Subject: [PATCH v7 01/12] usb: dwc2: avoid device FIFO access in host mode
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261207-dwc2-low-power-fixes-stm32-v7-1-fd6360a5950f@foss.st.com>
References: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
In-Reply-To: <20261207-dwc2-low-power-fixes-stm32-v7-0-fd6360a5950f@foss.st.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, Douglas Anderson <dianders@chromium.org>,
	Stefan Wahren <wahrenst@gmx.net>, Artur Petrosyan
	<Arthur.Petrosyan@synopsys.com>, Amelie Delaunay
	<amelie.delaunay@foss.st.com>, Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Jisheng Zhang <jszhang@kernel.org>, Felipe Balbi <balbi@kernel.org>
CC: <linux-usb@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, <stable@vger.kernel.org>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: ENXCAS1NODE2.st.com (10.75.128.138) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF0000848C:EE_|DB9PR10MB5308:EE_
X-MS-Office365-Filtering-Correlation-Id: 80870704-4693-46ce-1e31-08df544fdc41
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|23010399003|82310400026|10067099003|56012099006|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026140227099003|22082099003|18002099003|11063799006|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	k+jTt5vWwTEqibCdZJuD5YhJxcaFR7Dsboa0rt0dC1Tp/wIYcUDtQDuaTque2vQnb6nUfXk3qmxDVvtyGa5duOP+eIKs6ddna7W1LWElIkJ8P5zxOPD7ZQkuEYgvX7dDoLmJFMnshCJEbjRqHR5F6j6eD0hUOqADMeExN4y9E1Odh6/NuoXrlz/rwdaDaXmeXav2kyXNrZ84OqAaad3R/3iXwn5VDGD2GsPgsR75zwo9wPI6VuYliFbqKPaPyltZbmwJ1NJUY2ZP4RBswkyUtvPwtrSEtIpVFqemQWOtu5mCfHyEBLWX+4GD8CxneIABOkOVRc512c263L2uXHZd8ni55892tStIuDKSe9M6ilXAx0lGQSKJgoFJyefWOJGd2N79v2KHqSNItuYZaTBPJ93FAc9CBPwx2E+DZuO74Qaw883blxgQY9zuQHrzxmWOzYxw8RJSmZ8ed6G6FP/1YX+xfY1GSQsQkGewOOtAikgKdrfGlEeclZe/ISCkqAOSMs5K2DeImyEuf2Cm4O6lJABa3iHW3h2bZor/0aegVszsZ1yaeDvNEqhKlIgaZbtQ8rKGtX9WGTIWDC1F6fLWNX1pJO7orsT9bxAlnM1jEl6JWIfC4e04vFuzdQ50V+pPGWnDLVSDMwq9qVoIIj80GWXV1w3fuA8gMSZ4orq+CMI=
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(23010399003)(82310400026)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026140227099003)(22082099003)(18002099003)(11063799006)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LGyjLIn3q2+dahi3nJQ2HCMd5KkSmuDPGk+f0Pgi3NvuQWzFt9HFokKf74gGySYiDTpHwrO4TcA5xDOhnez0vj+qLpUS1ZLvn08ydceMU/cPCZT3uJMemx9w2jYICxxIEhelJPEWT9/zN+2xWMY57qxioOmHBvf21O8+4pim8LJKsFz/o2bGWiQnprGdVvi9uh5TKLIl0tg+TQaSf7Cpl1oih5HS8LnzqwcyDp6DsO7azqaLriEJa0aQJSAUqtAXgf2t9Lq2E1MVMQNV0RDxBdbIPLxAJ3bm9kVTskG3mCySaLmkdW5WYlJJc6cO01ZRAcfozmE25wJBOGwbz5xeAEOEm6bnknaVKYLdicJHn632cQMd3o8AsmkbvaUPS7VsmH5FvVEHMLEYyOAyibTMETyCaEkxMt168y51Ai6DVpL/7bzjG8OWdtH1VXv6ZV+8
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:50:08.3863
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 80870704-4693-46ce-1e31-08df544fdc41
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5308

On a device-to-host role change, the deferred connector-ID work
disconnects the gadget after the core has entered host mode.
kill_all_requests() then reads device FIFO registers, which are not
available in host mode.

Skip the FIFO access outside device mode; host initialization flushes
the FIFOs.

Fixes: d2471d4a24df ("usb: dwc2: Improve gadget state disconnection handling")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-233788@kernel.org/
Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
---
Changes in v7:
- new patch that fixes a pre-exiting issue raised by Sashiko, also visible
  in subsequent old role cleanup patch.
---
 drivers/usb/dwc2/gadget.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index adc3df0ca7dd..6cae73cf00b7 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -3345,7 +3345,8 @@ static void kill_all_requests(struct dwc2_hsotg *hsotg,
 		dwc2_hsotg_complete_request(hsotg, ep, req, result);
 	}
 
-	if (!hsotg->dedicated_fifos)
+	/* Only flush dedicated FIFOs in device mode. */
+	if (!hsotg->dedicated_fifos || !dwc2_is_device_mode(hsotg))
 		return;
 	size = (dwc2_readl(hsotg, DTXFSTS(ep->fifo_index)) & 0xffff) * 4;
 	if (size < ep->fifo_size)

-- 
2.43.0

