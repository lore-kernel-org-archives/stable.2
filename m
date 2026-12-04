Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796390564;
	b=IMhvKsq/0NU0Y7TwaSxPHmrDCRpCHFe5GnPLmyHqmvz7/NGk2HysItpsHjXLYT4Rp8DL
	 k0TiBC4NCos7/DSQ7gYCVIdz1GF4ar6sQDgggntJlEXow16xn2ACwAdiRjpk3lBPv4sEM
	 UiM4vyQ8tbWxJTDlDfzF0dRAH+CFZ4I+yMQ50MM3us3mg75nNY4a4h4oe28MFLmtwUOAM
	 ej97DUiot/KNi/HkA1rLLBy88/khQ9B7gziPRpT3jy91iefQXr4HojbVofsvJGbX2sMxD
	 wRjO5ugEQHVR9fxOu0S/xexRk7vaZUk9/Os0lEr2ooyqljxU5As8TxRaQcM3BEAYCig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390564;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pli9sfS1jI+17eeVTo0Oz3OHNgURHrQrdTJ8wjwFSd4=;
	b=3wviL3z43sTj59qDItX8ZhSR+pvnBG4pOQgNaiZxJSr5yEICTdPBxghgSNuI0R8/bZ+6
	 pSIb75nX1VHxolDor5JPs66hcSlJr6yMsHAjJ2ZuNBKS1WyJHvgleL+qLXnAMdEOj+F8Z
	 jQZBe14z/RhkisWKib2vxzQLoL/UljOecplVlyRBs7AFKH8iwEfwaum1nDF3GqjjBH7CA
	 O68JrWw2C88Gz+UhW5pnGa1zPiIykuQS8L61eHIA4yVwt9n2fGRB2yGqf/jOPCU7bk++t
	 tDOGJj9Z/dw2GS8Ww46Bc+FTKAIyVetiWOhR7lkKjbiMebkFJ+1XBrYoTGSGiHE2XLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gdZ+dDir;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.69
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011069.outbound.protection.outlook.com [40.107.74.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEB6606A686;
	Fri,  4 Dec 2026 13:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DEB6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=gdZ+dDir
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bYCb425p+4XqQLX+QE0u4naQokZJigsP/y2x2rfWN4gGATMGVidIXltCtwBsrXgwWemEflDmGKnA1c0MWPP4Yzl7zdmHcoyGrwqYILOoKqnIiYwodnuAgY1iupEHrGAlABDXxb1bM5VO6+LRf/cMdQJoRIC0Q6weEyw5BLxG8dPjVqyzJAhetM0KNtqOwyUR/+fA9jYHKWvrVLzXQnfCq+1irlgrGW7geH4UxKzfw6rFDg/rO/zdnAosvNZFD2XkZEJlL3c1b27vQwI1CiNxmaM8wpXGWjmwvG2Fq8Z9YTRNE4MNiRXqJpn/2ozKoI3NwW8sLb7sRi2OVbrfISY4Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pli9sfS1jI+17eeVTo0Oz3OHNgURHrQrdTJ8wjwFSd4=;
 b=QvcwhXatgd8ZqS+1y+bcA1MPrADv6aIA6y6MddM8d6lSj06GsD6Av4AR/XGJDudbQyCmGCe2OrFIZ37ZD+gJkJ0jdAMLIqxzhLPVWOxUzgxPG1Bh9pbKeM/0lrswo1tXv+3AHrEZoMSHHObhRQci+gal7tC2sfS7Qqk2IARjp+NbeOXBSVXg/Cli95HLTLRx7dsayJ0SlG7IlLbzCJdfafLuTLCcSxTzOE/T90YdeCugYQMGRqQQtTJal+vtbA+oQiFbc64NWtv9M817DYG5DstulksedXWzmz0XwEQES3hUK1buhZ8xzKFH7JQHz1xSmJMW4Rr5N0wYMm0zu1+w8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pli9sfS1jI+17eeVTo0Oz3OHNgURHrQrdTJ8wjwFSd4=;
 b=gdZ+dDirUEE/srq/j/R6krMdO1VZrOsw93X/QqkrWJ1KTlw4VWYJX8pca0E8ejFGvTKjbwhaHlH7Y06ymDbkjx3cZubUgr3jG8FYBvY6a5dw0GuZPEeaCLqvQLmN576VJ4+avVRs3PGOhZYeRRE6n4meHLELfnCPCBp8BYVB4vg=
Received: from TY4P301CA0017.JPNP301.PROD.OUTLOOK.COM (2603:1096:405:2b1::18)
 by OSOPR01MB12184.jpnprd01.prod.outlook.com (2603:1096:604:2d9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 13:22:39 +0000
Received: from TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:2b1:cafe::3d) by TY4P301CA0017.outlook.office365.com
 (2603:1096:405:2b1::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:22:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 TY1PEPF00046B4F.mail.protection.outlook.com (10.167.253.39) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 13:22:39 +0000
Received: from [192.168.1.82] (unknown [10.226.93.179])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id 935A3300020C;
	Fri,  4 Dec 2026 22:22:29 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Fri, 04 Dec 2026 13:22:01 +0000
Subject: [PATCH v3 1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C
 buses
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
Message-Id: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-1-f502c6f6947d@renesas.com>
References: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
In-Reply-To: <20261204-divo-ssgrlpcsrc-2966-i3c-v3-0-f502c6f6947d@renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 Diogo Ivo <diogo.ivo.sx@renesas.com>, stable@vger.kernel.org, 
 Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796390540; l=1971;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=kPtkx68BZJFNfS+05bk9xw7+sEV0Sf3TCQW+k3z6vJs=;
 b=oGUEBhZ5txIqXBOoGjpNrgCkvzw4CgjydeFAPF2NEosYK0R6bruWzIGMN9XiWJJgaQKepBUw+
 RX0qtknfc/QCsGnrgUWwrzBW6wpQOtRQys/8c0/breSWCJXgzOoNMro
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY1PEPF00046B4F:EE_|OSOPR01MB12184:EE_
X-MS-Office365-Filtering-Correlation-Id: dcb733c9-caaa-4e30-224d-08df5209ab39
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|376014|23010399003|7416014|82310400026|921020|56012099006|261102123227099003|261021121427099003|261022105027099003|10067099003|261028144727099003|261026140227099003|261021123027099003|261009223027099003|261009221227099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	wJnitfsC805H2xLiggHpQXGtbA7Rc9D/vSYxYrg/O/Wwh0q2IMYQqIkTDXOP/WOCuAAINGDcjYtVu+mYnQcQyf5nfLDpxxJId+9AVPG3YCTrPZpD3NFTw6FHSXXaW9BVNa0UY3fXbnYCPX2kL5gSyFZekRg3cTJiQtzNyBltM9GWwgT0/Vp3nG31+kw5jJG0yk7u3JJ+AX62bxYSczNB3uMn4M4miBcaaKfxozNvhoX6674TAU2ZbaQEhoehaSyICHWwOtS9sU+hEjYBy6DAFjF5puVDgDhh7AJshW7AfPWDmfKTi5VRqAQDHaMbtDCVfaRLJ2eq0hV3xNXE+IRFa5nAQflEXQqN08G50jnAF05wVIV+MZDoGL5933NPDJM129LQGvJXSrFW9iXIBp8DO0cnY2BQQ6zCB/B3CVQST8VcP6PquxcE9JPX3/bZXWcvBdOmFbyJVKB6E6pZGTU0iOk37UXPFJp/3jK/0fTIwZoB28hogKYe5m4jOiqSV/+OmliFrqvlNqtMi6yxGFn4vGTUbO8z+KQPgj6JhnrIWP5cJkJPB35FIf6aiY/RXbT/QLFwTqDjgruFo2brMFSqyO1yGAgj73v86fFj6TUYwknynfV31XXbs/v9YlYL1RFkHEu17YTwo17f6IOqUOOiIJ2Jl2X+6ZZvnFW62H1aQjP6ZwMLt0kccNGB/NmDYsJiyHVbGPbdlEcnNSb4WXRSRK2cqrkUl8QQQJg1qfGf/qffbNLm2iajLJsWN8GN00pk
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(376014)(23010399003)(7416014)(82310400026)(921020)(56012099006)(261102123227099003)(261021121427099003)(261022105027099003)(10067099003)(261028144727099003)(261026140227099003)(261021123027099003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	W8Cf7LAIUnMHtHWPPQffJL7gPrKZC2iyR99kg19xMNAJNEF4w51zgoH79Wj2uGrtFs8hAqZdQAWwM1TCLWXfdOakNjc2siOt3nl8HVsqguE3gx/t+cIXQH8dwc5r9nFTG2rq4YHmqKzNko+MZ8VpLeHKZj9TCDNoQXIjdiLOwNBc+MlH8sy1dAxOKwx4J1PkO0B1twxOqtcpaHgYD8ClUVPMscXJloNxdQowu4x+RZIv/92A5dSHZeX5HmLT1yVAMPkl4d3jCEATC+O/091MRgSydzV/VmUBfc+zcBRR9SM9QXDsnZeU2UpZ3QXZ2muFxAkderDBmgogbqScMhYDTGn4r3VjAlnw1F2TSJ8nsAttOEjg22ezV0P14fS5MLA2A61m/82pnue/yBWby59A8EPU4hy8W046+wf7pdG8/6of7IYejCO8Ph7DlI2l0rDT
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:22:39.0221
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dcb733c9-caaa-4e30-224d-08df5209ab39
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: TY1PEPF00046B4F.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOPR01MB12184

On a pure I3C bus there are no I2C devices, so the I3C core leaves
bus->scl_rate.i2c at zero if i2c-scl-hz is not specified in DT.
Deriving i2c_total_ticks from that zero rate programs a zero-width
open-drain SCL into the STDBR open-drain fields, which are still used
in pure I3C mode for example in DAA.

Fall back to the 1 MHz FM+ limit instead, the fastest rate an I2C
device could have, so that a sane open-drain timing is programmed.

Fixes: d028219a9f14 ("i3c: master: Add basic driver for the Renesas I3C controller")
Cc: stable@vger.kernel.org
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v2:
 - Substituted if/else with ternary operator
 - Picked up R-b from Wolfram Sang
---
 drivers/i3c/master/renesas-i3c.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 5719b78f0503..9ae901008c6c 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -579,7 +579,15 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
 	if (!i3c->rate)
 		return -EINVAL;
 
-	i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
+	/*
+	 * A pure I3C bus has no I2C devices, so the I3C core leaves
+	 * scl_rate.i2c at zero if not explicitly defined in DT. The
+	 * open-drain SCL fields of STDBR, which are used for the DAA
+	 * pending read, are derived from it though, so fall back to
+	 * the 1 MHz FM+ limit instead of programming a zero-width clock.
+	 */
+	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
+				       bus->scl_rate.i2c ?: I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE);
 	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
 
 	i2c_parse_fw_timings(&m->dev, &t, true);

-- 
2.56.1

