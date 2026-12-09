Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830167;
	b=xBxUv9W2z+WByNu37Jv9EAIp+/Wf9S87HdN64sNJmKJSCuMca9CzBhhzDg8yGjXF5z85
	 YlVq9xDa299Y23olGL9dptDo1ZqUmmHDvPlBz2VXg7G31XnMi1LshqIQQW9RMLyUF6Hio
	 Ul47M9eZ8MPBYUnfAyAq04Grv2c9HPfhbgixgGxuumtrz1DbdxK5fyXUyTZUmyehxQAKd
	 ic9wsgm3O78O1BUOBKePuGpV0vsykMQuYLVGwKcTh9Y2L4vOzsPxGDjQtoXQwuh2a6o7l
	 nNqnya5k7UuY6EV6HxLuiPGUDEWF9CxScmF1CTjWhNI++ZeFCCh+OM0rK5m3HJq0unw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830167;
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
	b=AP247AD1KdNZnumJBEV845B4knY6vYjEtPj50mQZbQ2d/ezFIbQeUCGdFpdFNVsFRJmW
	 v44d9nevXxDb0oEsL8PJr28x/HvV3vdgIwI62k/3R5ONX6+NFFrAGQkp0Ej5JjnD+NfQY
	 GIXjKj3Fz8fwnwGbmj1NQDNJVXtPfD7CfVSxbqLB4NXCugMA+znCgQ3fRP75jDkgvVzu9
	 0JoPzisndm98daHL5XtZQ3q2ePPBWVcYKkqeCbC7yg2+d0YX9GTAlGRNNuDsjS+868tNO
	 AyY8U5SDxeLr8tQDL8SdsH21xLcb4x/RsIzIExFMf2OBwfXlJSrEIUfcB5C/vJ6lbVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KGf6ySOx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.68
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013068.outbound.protection.outlook.com [40.107.159.68])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCAE606A693;
	Wed,  9 Dec 2026 15:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCAE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=KGf6ySOx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WfmYZ4vz2yOv6K5kK63ADfCx5QZx7JY7rMa8BBdPoknBqabthfrLEnRj379a3gYSBGHc1lli0iDxwkChLmTyoh62zrDwD9mX8/dxrulNkQ9mKKOpGw7ys/w6vmo/Li1ocyNC/PTd9WFMYxlUombmYkFt2kbB6F4cOlW5wtlGVgy9ZhX7otMw8RFewcqPgfBbA5wXe/t5P7Z1kr3nGwAcJ3qxdZLKwNOChi6WB4FlPy66an/roS3fJw24oDn0QTP3VpUs1LQWl+LLB7I/jCf0GEvaSKXr4u57dsEy9OeuBve7kWler+4qQk7E63HzLDADf1w3lG6Q0Gf2yHEBi/V0NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0PbofwtQxnw0OcHsoQ1rWRVnKJSf7sWVTfkmvCaeRK4=;
 b=X0rxpVCuHunDGCWL2C9J/ptkcmw+emESPF/VBLh+IujtkX72aZWnqNsXUHT//py2+Z+tZzf5YElmMfoUP7Q+hPpVHFf0RfaBhRjQMHCWS3pWC2vcNLUhlLDpBOwqxsVnSFkmGvI+8eu9M/Kz31JIAgp2qTpPMt5hgFqLmP+lJUy1poAgjEpDSyXONfFCnmVagulfkCqKF8gW1CmolDVKZakLcjZsnM8Rydfggue6hvDjrnwsbKM6YTRICO4Cts1Jirgo4rd2t+TpGM1qamqUG3/UQ282E71o3EUBB21j0xw+1N5XhSPn3ItUROAN/eaNvFvZuy/i2icld9rVgDf74Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=synopsys.com smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0PbofwtQxnw0OcHsoQ1rWRVnKJSf7sWVTfkmvCaeRK4=;
 b=KGf6ySOxFmzFZWSlN4P8bKjaXoZ1ShvB1vFqgjr/iWDsvdZ6n3xr03x+CkNwKsHJRCEJXPAOI9je/055CmjhqPeADVmWA5wsvwhNPl48N/x9YKAecWqF7yM8fAmaQr07Egl34HhfLZLCzhnIOkMhbpoI0X9v7oaV6xI7Ts8aYmAIk7+OffHicaO8YNM50FSdkGyAhFhI7OtsZxJOH+0NUKk0s7NeWFuoZx8eM1++DiXllNH3WZ0ZMWGuDzQqr1qFnMgk6e71QX0wTI2F8LCideZHXsaSf9gzZrKNNC4mBy1C8Lem/PgZ3l9QN/A9jZRd3Sga1DBU9d2XjBWzRxOlPA==
Received: from AS9PR06CA0771.eurprd06.prod.outlook.com (2603:10a6:20b:484::26)
 by GV2PR10MB6549.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:bc::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 15:29:15 +0000
Received: from AM1PEPF000C1ADA.eurprd02.prod.outlook.com
 (2603:10a6:20b:484:cafe::9f) by AS9PR06CA0771.outlook.office365.com
 (2603:10a6:20b:484::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 15:29:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AM1PEPF000C1ADA.mail.protection.outlook.com (10.167.242.105) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 15:29:14 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:30:22 +0100
Received: from localhost (10.48.86.251) by STKDAG1NODE2.st.com (10.75.128.133)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 9 Dec
 2026 16:29:11 +0100
From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Date: Wed, 9 Dec 2026 16:26:56 +0100
Subject: [PATCH v8 01/14] usb: dwc2: avoid device FIFO access in host mode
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
Message-ID: <20261209-dwc2-low-power-fixes-stm32-v8-1-d8faa41e00f2@foss.st.com>
References: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
In-Reply-To: <20261209-dwc2-low-power-fixes-stm32-v8-0-d8faa41e00f2@foss.st.com>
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
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADA:EE_|GV2PR10MB6549:EE_
X-MS-Office365-Filtering-Correlation-Id: c8d870c0-526f-4211-4f0e-08df56092ea1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|22082099003|18002099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261028144727099003|10067099003|261009223027099003|11063799006|56012099006|6133799003;
X-Microsoft-Antispam-Message-Info:
	BIOI571CN9T7quzCKR39QSsnMsUDzWSo67SaPF+zsLu1fhHHrS1Tienyfy8GdctQHAjxMrKjkT2JOyOLErl3DSbfzxPrte/jbDodT/zQV2oA8C7i4ekt4QIDcEHQbinwWh2Zz9SVwWnwxk70XqJ8i7hZWW11xtLPMm8aZFaQ+r12jMt495Kat+AnMEvswuzqQSPK2q7HG9YHKdRQiwzlVc2jG3x4bEVHpY7jlZWbAfDvjk9HXVMskASi9gKDZ3SQdfrKlIxe0rmDrjCRkmDhjRODhW2gRVu3m4m0GZWcbdfkYaSlTvB3DZ+bbNOAthLP7WZxclTbmceM20GKF3rr7193FY1r6hoU+9J4obDq/YzvoUdQXXpgutjlhDiae9eurSzk3y0Tq+jRKk5cz+Ux+w7ItU6n6MI/tbfZlNmfodvqYw7v8VxrUeziEbvQ+eIz1dfCrMBKW4yDnfofA+qmmpZwBKuOppZAIPUxZAERWLJnxV74B6zRmfKr1jabbUk557yYIly/rjHobZi7b7DQEDAxEwq5ZLE/cmlN5a3aWa9pgc6DFswcW7LU/9tpMiVi3vqKihKOMxaF8g0lPdnGqyKxRr9w8xej0J38/kHvAE6h5dfh0q77MBL0c2z6l8z7qxKzdWWm1WzFJ9ir4MfaFQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(22082099003)(18002099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003)(261009223027099003)(11063799006)(56012099006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fWkakfLKot3Fdt1XrjmbzZB3mCdTQo+1l+dIqXhEUP88lNuKH8b2hTwb/ViRgRRuBGMm1SakUh6g89+OIRrspJynJM9NZ5XJblwEAXIz82BDpoQX8l0Pbp49RbcR8kgcI/uHXV6j5Mvua8Vr9tXggtc4DZ+6bQ3/dAxJrPMUT1K1BXQ04fEURoOO69COSE0bsqF74myg+hZURmEqODmTcYO0aqLJnFWPX7j/OuFidY20H07/pGww3snqAf2o3eL+Th3wvU9jv2oFjHEvsA8XuK2fcfPl8u5AbYqEPxb/4JtWx2SkEuwicKhC4rajaN8jTaFz1InP0M4WqUL4Fc+BQFQZTRTABYwlgwO2tTTCLr20b/8xwPf78feWD5fXf6+UaXO4QCU74zrbngOBp0FTBSOG34Oi9DQVi1qZlgiLJLaBFY6EdlnKkgJiT4PmEzNv
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:29:14.6137
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c8d870c0-526f-4211-4f0e-08df56092ea1
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADA.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6549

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

