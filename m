Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816251;
	b=WCDzJDpOpVSGfJB5dpKpJ62qLE9MmZDoygBzHBhaR8twtVLTWnrmdB0hp3z8rW2js+aK
	 YAXTsphh9Wa5MeWHOIESvFfPoXPlJD6anUDQacNDPeXperQfjuX8u2GOBrQD+2OKBhHab
	 ZAd3rbKO2dSP/gjaFwFZ7TOkIje8Tb4Zfp7Q/3TatgEhqhP156Pwf9ds3DUQ/JvA52gMy
	 2kjbXTfqyDopQLOUhIW5TFOm+YT3JOhE0e+cCDgZNeM9c2im3dogwzwXv6y7DeY+DVuwK
	 xSLRbi/GNBo4bc+pWPglHV0VRwefZl67Dw1IJe4qtALjYVJ9V4/z0rC51tZTRFmQFmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816251;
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
	bh=6miIfyLzlMaO+ahSHDw1d7eAeVJzb1MgdECli6cWJdY=;
	b=q2iNB1EkaZ5NVOkMsFbnZWMTkSdoCwFKhjTt+PR7jqqfGLf2F0WpCqzZQy5N8V3JH7wz
	 CPhN7oVezZJ2ezpZPu807p6/fyY7VhjHqGqiTbHBt7tXAPOmoPiqwBnpLO4cvjhTxqkIs
	 koByn+1lGd/aEc87UAqTj6L9LeOsSv8Hsp98Cpbbyqr+hEiSm+PIkJLemqyM2+G8MYJuz
	 bopL3e74f8W+pFDjfDdUjRHbR5G5DPO2kHEsJ+pdB2GeCsLJx+xEGJzvvNOOLbkxw0uQr
	 zW+TjniPodQZVIE733OFlfwsL0DwTcEQvpunMHnYHLDelVar5gw1ltDO1oVqx1GWWLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dxm2EovK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.229.41
Received: from TY3P286CU002.outbound.protection.outlook.com (mail-japaneastazon11010041.outbound.protection.outlook.com [52.101.229.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5128606A31D;
	Wed,  9 Dec 2026 11:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5128606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=dxm2EovK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LEbYbmRR9tpMELcDfvdrZ4043VxakllNyRGrMZFiw4gdzNU5amnpisPLSW0juCwhcZKPDGmkpqRXq88/D1Hor0KYTrV2ASxOj4pEGpQMSxxNQR53CimtFHY7NvZ+IdBeTQzxYd2N6RogzAm7dmgaKyfZ6Zdj4aykzkCOt70JSFHjjQ2YIky3tgK5XbDPGiOV7yhYaL/i1HfbFTyjYQXjPTYhxMS5oBAalSWrh5U6QtooyuW/fiZsmFiWD55VHK/r//SVwERaHW3eKSF7Ze00XaicsHgUqHeN0UFsl88QsxMEKKmY+6Z+DBKc5ltP0leUZxgPh0kfFkBNE0MAFPHiIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6miIfyLzlMaO+ahSHDw1d7eAeVJzb1MgdECli6cWJdY=;
 b=u4yWQpRnE+RQ0Hj9YsWyoNlJsiLMqXMoCK5tGQMX207v/YoZlweUf40Rg2VAD7OxOGOb8cYhoPCW0rGJ49rZokpmk8danJlfNrlNdEVPg43uKkLu3KV4eSk4jGtocqoz4lsc/RoOz2U+sBtpDFEoFxjHjB6107+efiR5IS+u7APe/PrD0Ze+CPXH7st38RdbUyfAOtC/b9F8YVtwxS3JFaPWBTEzfeoQWYSJ0aHQ3FqWJbQ4xNLmpdBG5xiiTUDktgVUYUPF8dugvsKj24fzvfzDzkglg6QN2XMOVl8N+hmfUmYYTQsXKcPoyd7dmWPBYp9gKyr7n/IESpSs4tLGsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 8.62.32.50) smtp.rcpttodomain=baylibre.com smtp.mailfrom=renesas.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=renesas.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6miIfyLzlMaO+ahSHDw1d7eAeVJzb1MgdECli6cWJdY=;
 b=dxm2EovKIMrSyKWNWZu/nL4B9CCHMai5A6IjBlA0c9DPVPHieyHQkUYWVRfUjRf1scc8LERCvV5l6eQxHJOcwOmHMPz9o/JeSGhsuaD7gGeDUNa7yMnmcRg/jsYaWf5a9WlNlQREvmWGV93iG5ELxnxd/jT1/In2+H4bkQ+1NyU=
Received: from OS7PR01CA0284.jpnprd01.prod.outlook.com (2603:1096:604:259::13)
 by TYCPR01MB11658.jpnprd01.prod.outlook.com (2603:1096:400:378::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 11:37:27 +0000
Received: from OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:259:cafe::13) by OS7PR01CA0284.outlook.office365.com
 (2603:1096:604:259::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:37:26 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 8.62.32.50) smtp.mailfrom=renesas.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=renesas.com;
Received-SPF: Pass (protection.outlook.com: domain of renesas.com designates
 8.62.32.50 as permitted sender) receiver=protection.outlook.com;
 client-ip=8.62.32.50; helo=ejcrelay004p.adwin.renesas.com; pr=E
Received: from ejcrelay004p.adwin.renesas.com (8.62.32.50) by
 OS1PEPF0000D213.mail.protection.outlook.com (10.167.240.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:37:25 +0000
Received: from [192.168.1.82] (DEU-5CG6192QFB.adwin.renesas.com [10.226.92.71])
	by ejcrelay004p.adwin.renesas.com (Postfix) with ESMTP id B66293000225;
	Wed,  9 Dec 2026 20:37:16 +0900 (JST)
From: Diogo Ivo <diogo.ivo.sx@renesas.com>
Date: Wed, 09 Dec 2026 11:36:59 +0000
Subject: [PATCH v4 1/6] i3c: renesas: Fix zero I2C SCL rate on pure I3C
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
Message-Id: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-1-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
In-Reply-To: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816225; l=2426;
 i=diogo.ivo.sx@renesas.com; s=20240529; h=from:subject:message-id;
 bh=3sCfjPY+OEh/qdY+CFWEvOG385a3Kghsc2tPJsx+UEU=;
 b=wSHIDmAMd0qmwne1y6cZL1pPRzaH9hA60pKXj3VSO5QfS7/J9KlgX1IfyyIaOr9V6G0jA6leY
 zUYhh7WjOgsCtoOevrISpPiT28jlAfzGIPFjcz7lCSDjqrvrPT9Rdwv
X-Developer-Key: i=diogo.ivo.sx@renesas.com; a=ed25519;
 pk=BRGXhMh1q5KDlZ9y2B8SodFFY8FGupal+NMtJPwRpUQ=
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS1PEPF0000D213:EE_|TYCPR01MB11658:EE_
X-MS-Office365-Filtering-Correlation-Id: bc510c99-67b8-4c5a-fad5-08df55e8cc6e
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|7416014|376014|82310400026|23010399003|22082099003|18002099003|10067099003|921020|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	SslJTsTx93ZScbDEDR7ySmKn6cHwyLfZugHQpv/hey3Az69okgIr5/966sTkm13DfP6l+BEVYMuSG3RXPHSi6aQpXpLzfwvDHvQT4nCvXHHNTa8kcLVayQ2E5JKEqpRQhASIY6zmXakv49kTtHlVAs941UpwkoE7pxP9isIGIQWK4cMAyGHf6lWaImvkc9P4RPJKadPeWe5K23euVCKvmJYv8XIW0MWU8SqDcKJLoKcSR6LFzEWoBxBiZzGAApZWsktr0u8z5lCRKEwueXhEsP+wiHerQd42nz+Z3RG0bbrv/5GC2UH3hXpXW0B1o/QB9GZarBTsPnQjfaXXYPY2iRAMP0SWQYmRaF3WkgxEHwx6PqLRAgEEGbC8NPMv2R5n3dU2m2CH+MtSb7knYo7vejmg/EWDFAFYPWxD7lw3qMs4Ejq7P4XNYd0ycCJqza2GRC8MZuG0OBAvFhykbC3xLZWje4TQfqdakPfuHiR83jd32kWgILckxeXmS5RfSxMomSxg/M8Avvo0uZnq27llFqL3SzG/FVT759ZXPuKTEl1Qzx6kOS4zF77kj6VMO1NCRlLBss244A7FzR9pDFGg8UjcmimBdVEKObL4kpcPu+bPodNY9cTU+YcClewWmd1zZTaDPPEdU+BsLe+J8fODnrA+13G/aNbpPqIHKx/PX+lVk0tQG0wf588ZWKn2UGULkVfZ+w6ErqbU2ym4mV0WyUADZiJMXO3/WAPY4bL9Q89Ep8aVaBervARBPZ/80y7r
X-Forefront-Antispam-Report:
	CIP:8.62.32.50;CTRY:JP;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ejcrelay004p.adwin.renesas.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(7416014)(376014)(82310400026)(23010399003)(22082099003)(18002099003)(10067099003)(921020)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CbQ7wHdlA5RH/bGEHUYBVaX7A7cslCdkJdfmf22SwqOoP9fF+Tw0bQQEL/HBaohZ8Cza06Ki3q1eHB9oxXs4g/SBoJUOvg+s2sLLC/0WYFxLlUw6erklCHg7haDT4sZWTFMj+hyKdQaFfA+9OxLGtCaW98+tZfFaKIAFUxxsyFgWpHnf3za96ofxmLMjgkKpV/tuHHQnsE+47xzOPmsLhx1i7vUZ4CALSBRulKB4YyUsTxjvqwI5P2s9iPKjyVifeyonJMchR8JKsyFIbfMru41w5fc9XNtVM/zcLtPtOpTPEtiCZsIi8h3yrBi0PfKlYGqLe9bHJB7yru8JAk/Dj9a//txSAg1scpkouYsN+K/pdiDBFCKLAgtN62Anory7WZFiWAqFicEx+Hzme39kWmsvbxzWwvNtySnu7FX8XFmTbuPXjS4CtavFKnBIqi8u
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:37:25.9865
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bc510c99-67b8-4c5a-fad5-08df55e8cc6e
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=53d82571-da19-47e4-9cb4-625a166a4a2a;Ip=[8.62.32.50];Helo=[ejcrelay004p.adwin.renesas.com]
X-MS-Exchange-CrossTenant-AuthSource: OS1PEPF0000D213.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCPR01MB11658

On a pure I3C bus there are no I2C devices so the I3C core leaves
bus->scl_rate.i2c at zero if i2c-scl-hz is not specified in DT.
Deriving i2c_total_ticks from that zero rate programs a zero-width
open-drain SCL into the STDBR open-drain fields, which are still used
in pure I3C mode for example in DAA.

Fall back to min(1 MHz FM+, scl_rate.i3c) instead so that a sane
open-drain timing is programmed and to avoid running open-drain faster
than push-pull.

Fixes: d028219a9f14 ("i3c: master: Add basic driver for the Renesas I3C controller")
Cc: stable@vger.kernel.org
Reviewed-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
---
Changes in v4:
 - Fallback to min(scl_rate.i3c, I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE) to
   avoid running Open-Drain faster than Push-Pull on pure slow I3C buses
   (Sashiko). Wolfram, Claudiu, Frank, I have kept your Reviewed-by as
   the core fix is still the same, but please let me know if you want
   me to drop it.

Changes in v2:
 - Substituted if/else with ternary operator
 - Picked up R-b from Wolfram Sang
---
 drivers/i3c/master/renesas-i3c.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/i3c/master/renesas-i3c.c b/drivers/i3c/master/renesas-i3c.c
index 5719b78f0503..c92d6fb4a6fb 100644
--- a/drivers/i3c/master/renesas-i3c.c
+++ b/drivers/i3c/master/renesas-i3c.c
@@ -579,7 +579,18 @@ static int renesas_i3c_bus_init(struct i3c_master_controller *m)
 	if (!i3c->rate)
 		return -EINVAL;
 
-	i2c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i2c);
+	/*
+	 * On a pure I3C bus the I3C core leaves scl_rate.i2c at zero
+	 * if not explicitly defined in DT. As the open-drain SCL fields
+	 * of STDBR are derived from it fall back to min(scl_rate.i3c,
+	 * I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE) instead of programming a
+	 * zero-width clock. On slow I3C buses min() avoids running
+	 * open-drain faster than push-pull.
+	 */
+	i2c_total_ticks = DIV_ROUND_UP(i3c->rate,
+				       bus->scl_rate.i2c ?:
+				       min_t(unsigned long, bus->scl_rate.i3c,
+					     I3C_BUS_I2C_FM_PLUS_SCL_MAX_RATE));
 	i3c_total_ticks = DIV_ROUND_UP(i3c->rate, bus->scl_rate.i3c);
 
 	i2c_parse_fw_timings(&m->dev, &t, true);

-- 
2.56.1

